import 'dart:convert';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'ownership_scoring.dart';

class OwnershipEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  UuidValue _user(Session session) => session.authenticated!.authUserId;

  Future<int> seedDemo(Session session) async {
    if (session.serverpod.runMode != ServerpodRunMode.development) {
      throw ArgumentError('Demo seeding is available in development only.');
    }
    final user = _user(session);
    return session.db.transaction((tx) async {
      await session.db.unsafeQuery(
        "SELECT pg_advisory_xact_lock(hashtext('lostloop.demo.$user'))",
        transaction: tx,
      );
      final existing = await ItemReport.db.find(
        session,
        where: (t) => t.ownerId.equals(user) & t.isDemo.equals(true),
        limit: 1,
        transaction: tx,
      );
      if (existing.isNotEmpty) return existing.first.id!;
      final questions = [
        VerificationQuestion(
          question: 'What keychain is inside?',
          expectedAnswer: 'Red astronaut keychain',
        ),
        VerificationQuestion(
          question: 'What color is the notebook?',
          expectedAnswer: 'Blue',
        ),
        VerificationQuestion(
          question: 'What sticker is inside?',
          expectedAnswer: 'Spider-Man sticker',
        ),
      ];
      final report = await ItemReport.db.insertRow(
        session,
        ItemReport(
          ownerId: user,
          kind: ReportKind.found,
          title: '[DEMO] Black backpack',
          description: 'Found near the college library.',
          category: 'Bag',
          color: 'Black',
          locationLabel: 'College library',
          status: ReportStatus.active,
          isDemo: true,
          verificationData: encodeVerification(questions),
        ),
        transaction: tx,
      );
      final samples = [
        (
          '11111111-1111-4111-8111-111111111111',
          ['Car key', 'Red', 'Star'],
          'Demo claimant A',
        ),
        (
          '22222222-2222-4222-8222-222222222222',
          ['Red astronaut keychain', 'Blue', 'Batman'],
          'Demo claimant B',
        ),
        (
          '33333333-3333-4333-8333-333333333333',
          ['Red astronaut keychain', 'Blue', 'Spider-Man sticker'],
          'Demo claimant C: I carried a notebook in the inner pocket.',
        ),
      ];
      for (final sample in samples) {
        final claim = await OwnershipClaim.db.insertRow(
          session,
          OwnershipClaim(
            reportId: report.id!,
            claimantId: UuidValue.fromString(sample.$1),
            answers: jsonEncode(sample.$2),
            explanation: sample.$3,
            status: OwnershipStatus.pending,
          ),
          transaction: tx,
        );
        await _event(session, claim, 'Demo claim seeded', tx);
      }
      return report.id!;
    });
  }

  Future<void> _lock(Session session, int reportId, Transaction tx) async {
    // reportId is a typed integer. All claim mutations lock the same report.
    await session.db.unsafeQuery(
      'SELECT id FROM item_report WHERE id = $reportId FOR UPDATE',
      transaction: tx,
    );
  }

  Future<ItemReport> _report(Session session, int id, {Transaction? tx}) async {
    final report = await ItemReport.db.findById(session, id, transaction: tx);
    if (report == null || report.kind != ReportKind.found) {
      throw ArgumentError('Found report not available.');
    }
    return report;
  }

  Future<OwnershipClaim> _claim(
    Session session,
    int id, {
    Transaction? tx,
  }) async {
    final claim = await OwnershipClaim.db.findById(
      session,
      id,
      transaction: tx,
    );
    if (claim == null) throw ArgumentError('Claim not found.');
    return claim;
  }

  Future<void> _event(
    Session session,
    OwnershipClaim claim,
    String action,
    Transaction tx,
  ) async {
    await OwnershipEvent.db.insertRow(
      session,
      OwnershipEvent(
        claimId: claim.id!,
        reportId: claim.reportId,
        actorId: _user(session),
        action: action,
      ),
      transaction: tx,
    );
  }

  Future<List<VerificationQuestion>> questions(
    Session session,
    int reportId,
  ) async {
    final report = await _report(session, reportId);
    if (report.isDemo ||
        report.ownerId == _user(session) ||
        report.status != ReportStatus.active) {
      throw ArgumentError('This report cannot be claimed.');
    }
    return [
      for (final q in decodeVerification(report.verificationData))
        VerificationQuestion(question: q.question),
    ];
  }

  Future<OwnershipView> submit(
    Session session, {
    required int reportId,
    required List<String> answers,
    int? relatedLostReportId,
    String? explanation,
    String? evidence,
  }) async {
    final user = _user(session);
    return session.db.transaction((tx) async {
      await session.db.unsafeQuery(
        "SELECT pg_advisory_xact_lock(hashtext('lostloop.claim.$user'))",
        transaction: tx,
      );
      await _lock(session, reportId, tx);
      final report = await _report(session, reportId, tx: tx);
      if (report.isDemo ||
          report.ownerId == user ||
          report.status != ReportStatus.active ||
          report.reservedClaimId != null) {
        throw ArgumentError('This report cannot be claimed.');
      }
      final existing = await OwnershipClaim.db.find(
        session,
        where: (t) => t.reportId.equals(reportId) & t.claimantId.equals(user),
        transaction: tx,
      );
      if (existing.isNotEmpty) {
        throw ArgumentError('You have already claimed this item.');
      }
      final recent = await OwnershipClaim.db.find(
        session,
        where: (t) => t.claimantId.equals(user),
        orderBy: (t) => t.createdAt.desc(),
        limit: 20,
        transaction: tx,
      );
      if (recent
              .where(
                (c) => c.createdAt.isAfter(
                  DateTime.now().toUtc().subtract(const Duration(hours: 1)),
                ),
              )
              .length >=
          10) {
        throw ArgumentError('Claim limit reached. Please try again later.');
      }
      if (relatedLostReportId != null) {
        final lost = await ItemReport.db.findById(
          session,
          relatedLostReportId,
          transaction: tx,
        );
        if (lost == null ||
            lost.ownerId != user ||
            lost.kind != ReportKind.lost) {
          throw ArgumentError('Related lost report is unavailable.');
        }
      }
      final clean = _answers(report, answers);
      final claim = await OwnershipClaim.db.insertRow(
        session,
        OwnershipClaim(
          reportId: reportId,
          claimantId: user,
          relatedLostReportId: relatedLostReportId,
          answers: jsonEncode(clean),
          explanation: _clean(explanation),
          evidence: _clean(evidence),
          status: OwnershipStatus.pending,
        ),
        transaction: tx,
      );
      await _event(session, claim, 'Claim submitted', tx);
      return _view(report, claim, false);
    });
  }

  List<String> _answers(ItemReport report, List<String> answers) {
    final questions = decodeVerification(report.verificationData);
    if (answers.length != questions.length ||
        answers.any((a) => a.length > 200)) {
      throw ArgumentError(
        'Provide one answer per question, up to 200 characters each.',
      );
    }
    return [for (final a in answers) a.trim()];
  }

  String? _clean(String? value) {
    final text = value?.trim();
    if (text != null && text.length > 1000) {
      throw ArgumentError('Text must be at most 1000 characters.');
    }
    return text == null || text.isEmpty ? null : text;
  }

  Future<List<OwnershipView>> mine(Session session) async {
    final user = _user(session);
    final claims = await OwnershipClaim.db.find(
      session,
      where: (t) => t.claimantId.equals(user),
      orderBy: (t) => t.updatedAt.desc(),
      limit: 100,
    );
    return [
      for (final c in claims)
        _view(await _report(session, c.reportId), c, false),
    ];
  }

  Future<List<OwnershipView>> forFinder(Session session, int reportId) async {
    final report = await _report(session, reportId);
    if (report.ownerId != _user(session)) {
      throw ArgumentError('Report not found.');
    }
    final claims = await OwnershipClaim.db.find(
      session,
      where: (t) => t.reportId.equals(reportId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 100,
    );
    return [for (final c in claims) _view(report, c, true)];
  }

  Future<List<OwnershipTimelineEntry>> timeline(
    Session session,
    int claimId,
  ) async {
    final claim = await _claim(session, claimId);
    final report = await _report(session, claim.reportId);
    if (claim.claimantId != _user(session) &&
        report.ownerId != _user(session)) {
      throw ArgumentError('Claim not found.');
    }
    final events = await OwnershipEvent.db.find(
      session,
      where: (t) => t.claimId.equals(claimId),
      orderBy: (t) => t.createdAt.asc(),
    );
    return [
      for (final e in events)
        OwnershipTimelineEntry(
          action:
              '${e.actorId == report.ownerId ? 'Finder' : 'Claimant'} · ${e.action}',
          createdAt: e.createdAt,
        ),
    ];
  }

  Future<List<OwnershipTimelineEntry>> notifications(Session session) async {
    final user = _user(session);
    final reports = await ItemReport.db.find(
      session,
      where: (t) => t.ownerId.equals(user) & t.kind.equals(ReportKind.found),
    );
    final ownClaims = await OwnershipClaim.db.find(
      session,
      where: (t) => t.claimantId.equals(user),
      limit: 100,
    );
    final ids = <int>{for (final c in ownClaims) c.id!};
    final reportIds = <int>{for (final r in reports) r.id!};
    if (reportIds.isNotEmpty) {
      final received = await OwnershipClaim.db.find(
        session,
        where: (t) => t.reportId.inSet(reportIds),
        limit: 100,
      );
      ids.addAll(received.map((c) => c.id!));
    }
    if (ids.isEmpty) return [];
    final events = await OwnershipEvent.db.find(
      session,
      where: (t) => t.claimId.inSet(ids),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
    return [
      for (final e in events)
        OwnershipTimelineEntry(
          action: 'Claim #${e.claimId} · ${e.action}',
          createdAt: e.createdAt,
        ),
    ];
  }

  Future<OwnershipView> review(
    Session session, {
    required int claimId,
    required String action,
    String? notes,
    String? requestMessage,
    bool? verifiedCharacteristics,
    bool? verifiedEvidence,
  }) async {
    final initial = await _claim(session, claimId);
    return session.db.transaction((tx) async {
      await _lock(session, initial.reportId, tx);
      final report = await _report(session, initial.reportId, tx: tx);
      if (report.ownerId != _user(session)) {
        throw ArgumentError('Finder access required.');
      }
      final claim = await _claim(session, claimId, tx: tx);
      final next = switch ((claim.status, action)) {
        (OwnershipStatus.pending, 'review') ||
        (OwnershipStatus.paused, 'review') ||
        (OwnershipStatus.disputed, 'review') => OwnershipStatus.underReview,
        (OwnershipStatus.underReview, 'request') =>
          OwnershipStatus.verificationRequested,
        (OwnershipStatus.underReview, 'approve') => OwnershipStatus.approved,
        (OwnershipStatus.underReview, 'reject') => OwnershipStatus.rejected,
        (OwnershipStatus.underReview, 'dispute') => OwnershipStatus.disputed,
        (OwnershipStatus.approved, 'return') => OwnershipStatus.returned,
        (OwnershipStatus.approved, 'dispute') => OwnershipStatus.disputed,
        (OwnershipStatus.underReview, 'flag') => OwnershipStatus.underReview,
        _ => throw ArgumentError('Invalid claim transition.'),
      };
      if (action == 'request' && _clean(requestMessage) == null) {
        throw ArgumentError('Describe the additional information needed.');
      }
      if (action == 'approve') {
        if (report.status != ReportStatus.active ||
            (report.reservedClaimId != null &&
                report.reservedClaimId != claimId)) {
          throw ArgumentError('Another claim is already approved.');
        }
        await ItemReport.db.updateRow(
          session,
          report.copyWith(reservedClaimId: claimId),
          transaction: tx,
        );
        final others = await OwnershipClaim.db.find(
          session,
          where: (t) => t.reportId.equals(report.id!),
          transaction: tx,
        );
        for (final other in others) {
          if (other.id != claimId &&
              {
                OwnershipStatus.pending,
                OwnershipStatus.underReview,
                OwnershipStatus.verificationRequested,
                OwnershipStatus.disputed,
              }.contains(other.status)) {
            final paused = await OwnershipClaim.db.updateRow(
              session,
              other.copyWith(
                status: OwnershipStatus.paused,
                updatedAt: DateTime.now().toUtc(),
              ),
              transaction: tx,
            );
            await _event(session, paused, 'Competing claim paused', tx);
          }
        }
      }
      if (action == 'return') {
        if (report.reservedClaimId != claimId) {
          throw ArgumentError('Handover requires the approved claim.');
        }
        await ItemReport.db.updateRow(
          session,
          report.copyWith(status: ReportStatus.returned),
          transaction: tx,
        );
      }
      if (action == 'reject' && report.reservedClaimId == claimId) {
        await ItemReport.db.updateRow(
          session,
          report.copyWith(reservedClaimId: null),
          transaction: tx,
        );
      }
      final updated = await OwnershipClaim.db.updateRow(
        session,
        claim.copyWith(
          status: next,
          reviewNotes: _clean(notes) ?? claim.reviewNotes,
          requestMessage: action == 'request'
              ? _clean(requestMessage)
              : claim.requestMessage,
          verifiedCharacteristics:
              verifiedCharacteristics ?? claim.verifiedCharacteristics,
          verifiedEvidence: verifiedEvidence ?? claim.verifiedEvidence,
          flagged: action == 'flag' || claim.flagged,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await _event(session, updated, switch (action) {
        'review' => 'Review started',
        'request' => 'Additional information requested',
        'approve' => 'Claim approved',
        'reject' => 'Claim rejected',
        'return' => 'Item returned',
        'flag' => 'Claim flagged for review',
        _ => 'Claim disputed',
      }, tx);
      return _view(report, updated, true);
    });
  }

  Future<OwnershipView> respond(
    Session session, {
    required int claimId,
    required List<String> answers,
    String? explanation,
    String? evidence,
  }) async {
    final initial = await _claim(session, claimId);
    return session.db.transaction((tx) async {
      await _lock(session, initial.reportId, tx);
      final claim = await _claim(session, claimId, tx: tx);
      if (claim.claimantId != _user(session) ||
          claim.status != OwnershipStatus.verificationRequested) {
        throw ArgumentError('Response is unavailable.');
      }
      final report = await _report(session, claim.reportId, tx: tx);
      final updated = await OwnershipClaim.db.updateRow(
        session,
        claim.copyWith(
          answers: jsonEncode(_answers(report, answers)),
          explanation: _clean(explanation),
          evidence: _clean(evidence),
          status: OwnershipStatus.underReview,
          verifiedCharacteristics: false,
          verifiedEvidence: false,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await _event(session, updated, 'Additional information submitted', tx);
      return _view(report, updated, false);
    });
  }

  Future<OwnershipView> dispute(Session session, int claimId) async {
    final initial = await _claim(session, claimId);
    return session.db.transaction((tx) async {
      await _lock(session, initial.reportId, tx);
      final claim = await _claim(session, claimId, tx: tx);
      if (claim.claimantId != _user(session) ||
          !{
            OwnershipStatus.rejected,
            OwnershipStatus.paused,
            OwnershipStatus.approved,
          }.contains(claim.status)) {
        throw ArgumentError('Dispute unavailable.');
      }
      final updated = await OwnershipClaim.db.updateRow(
        session,
        claim.copyWith(
          status: OwnershipStatus.disputed,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await _event(session, updated, 'Claim disputed', tx);
      return _view(
        await _report(session, claim.reportId, tx: tx),
        updated,
        false,
      );
    });
  }

  OwnershipView _view(ItemReport report, OwnershipClaim claim, bool finder) {
    final questions = decodeVerification(report.verificationData);
    final score = ownershipScore(questions, claim);
    return OwnershipView(
      id: claim.id!,
      reportId: report.id!,
      reportTitle: report.title,
      status: claim.status,
      questions: [
        for (final q in questions)
          VerificationQuestion(
            question: q.question,
            expectedAnswer: finder ? q.expectedAnswer : null,
          ),
      ],
      answers: (jsonDecode(claim.answers) as List).cast<String>(),
      explanation: claim.explanation,
      evidence: claim.evidence,
      score: finder ? score.total : 0,
      verificationPoints: finder ? score.verification : 0,
      characteristicPoints: finder ? score.characteristics : 0,
      evidencePoints: finder ? score.evidence : 0,
      pendingReview: finder && score.pending,
      flagged: finder && claim.flagged,
      reviewNotes: finder ? claim.reviewNotes : null,
      requestMessage: claim.requestMessage,
      isFinder: finder,
      createdAt: claim.createdAt,
    );
  }
}

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../ai/ai_service.dart';
import '../generated/protocol.dart';
import 'report_mapper.dart';
import 'ownership_scoring.dart';

class ReportEndpoint extends Endpoint {
  static const matchCacheGroup = 'lostloop.matches';
  static const _allowedExtensions = {'jpg', 'jpeg', 'png', 'webp'};

  @override
  bool get requireLogin => true;

  Future<ReportUploadTarget> getUploadTarget(
    Session session,
    String fileExtension,
  ) async {
    final extension = fileExtension.toLowerCase().replaceAll('.', '').trim();
    if (!_allowedExtensions.contains(extension)) {
      throw ArgumentError('Choose a JPG, PNG, or WebP image.');
    }

    final ownerId = session.authenticated!.authUserId;
    final fileName = '${DateTime.now().microsecondsSinceEpoch}.$extension';
    final path = 'reports/$ownerId/$fileName';
    final uploadDescription = await session.storage.createUploadDescription(
      storageId: 'private',
      path: path,
    );
    return ReportUploadTarget(
      path: path,
      uploadDescription: uploadDescription,
    );
  }

  Future<AiReportDraft> analyzeUploadedPhoto(
    Session session, {
    required ReportKind kind,
    required String photoPath,
    String? hint,
  }) async {
    final ownerId = session.authenticated!.authUserId;
    _assertOwnedPhotoPath(ownerId, photoPath);

    final verified = await session.storage.verifyUpload(
      storageId: 'private',
      path: photoPath,
    );
    if (!verified) {
      throw ArgumentError('The photo upload could not be verified.');
    }

    final data = await session.storage.retrieveFile(
      storageId: 'private',
      path: photoPath,
    );

    final bytes = data.buffer.asUint8List(
      data.offsetInBytes,
      data.lengthInBytes,
    );
    final ai = AiServiceFactory.forSession(session);
    return ai.analyzePhoto(
      kind: kind,
      imageBytes: bytes,
      mimeType: _mimeTypeForPath(photoPath),
      hint: hint,
    );
  }

  Future<AiReportDraft> assistDraft(
    Session session, {
    required ReportKind kind,
    String? title,
    String? description,
    String? category,
    String? color,
    String? locationLabel,
  }) async {
    final ai = AiServiceFactory.forSession(session);
    return ai.assistDescription(
      kind: kind,
      title: title,
      description: description,
      category: category,
      color: color,
      locationLabel: locationLabel,
    );
  }

  Future<ReportCard> create(
    Session session, {
    required ReportKind kind,
    required String title,
    required String description,
    required String category,
    String? color,
    String? locationLabel,
    DateTime? occurredAt,
    String? photoPath,
    String? proofDetail,
    Map<String, String>? aiAttributes,
    List<VerificationQuestion>? verificationQuestions,
  }) async {
    final ownerId = session.authenticated!.authUserId;
    final cleanTitle = title.trim();
    final cleanDescription = description.trim();
    final cleanCategory = category.trim();
    if (cleanTitle.isEmpty ||
        cleanDescription.isEmpty ||
        cleanCategory.isEmpty) {
      throw ArgumentError('Add a title, description, and category.');
    }

    if (photoPath != null) {
      _assertOwnedPhotoPath(ownerId, photoPath);
      final verified = await session.storage.verifyUpload(
        storageId: 'private',
        path: photoPath,
      );
      if (!verified) {
        throw ArgumentError('The photo upload could not be verified.');
      }
    }

    final cleanColor = _nullIfBlank(color);
    final cleanLocation = _nullIfBlank(locationLabel);
    final cleanProof = _nullIfBlank(proofDetail);
    final questions = verificationQuestions ?? [];
    if (questions.isNotEmpty && kind != ReportKind.found) {
      throw ArgumentError('Verification questions are for found items only.');
    }
    if (questions.length > 3 ||
        questions.any(
          (q) =>
              q.question.trim().isEmpty ||
              q.question.length > 200 ||
              (q.expectedAnswer?.trim().isEmpty ?? true) ||
              q.expectedAnswer!.length > 200,
        )) {
      throw ArgumentError('Add up to three valid questions and answers.');
    }

    final ai = AiServiceFactory.forSession(session);
    final embedding = await ai.embedText(
      '$cleanTitle $cleanDescription $cleanCategory ${cleanColor ?? ''} ${cleanLocation ?? ''}',
    );
    final extracted = ai.extractAttributes(
      title: cleanTitle,
      description: cleanDescription,
      category: cleanCategory,
      color: cleanColor,
      locationLabel: cleanLocation,
    );
    final mergedAttributes = <String, String>{
      ...extracted,
      ...?aiAttributes,
    };

    final report = await ItemReport.db.insertRow(
      session,
      ItemReport(
        ownerId: ownerId,
        kind: kind,
        title: cleanTitle,
        description: cleanDescription,
        category: cleanCategory,
        color: cleanColor,
        locationLabel: cleanLocation,
        occurredAt: occurredAt?.toUtc(),
        photoPath: photoPath,
        proofDetail: cleanProof,
        verificationData: questions.isEmpty
            ? null
            : encodeVerification(questions),
        status: ReportStatus.active,
        aiAttributes: mergedAttributes,
        embedding: embedding,
      ),
    );

    await session.caches.local.invalidateGroup(matchCacheGroup);
    return toReportCard(session, report);
  }

  Future<List<ReportCard>> browse(
    Session session, {
    ReportKind? kind,
    String? query,
    String? category,
  }) async {
    final rows = kind == null
        ? await ItemReport.db.find(
            session,
            where: (t) => t.status.equals(ReportStatus.active),
            orderBy: (t) => t.createdAt.desc(),
            limit: 80,
          )
        : await ItemReport.db.find(
            session,
            where: (t) =>
                t.status.equals(ReportStatus.active) & t.kind.equals(kind),
            orderBy: (t) => t.createdAt.desc(),
            limit: 80,
          );

    final ownerId = session.authenticated!.authUserId;
    final normalizedQuery = query?.trim().toLowerCase();
    final normalizedCategory = category?.trim().toLowerCase();
    final filtered = rows.where((report) {
      if (report.isDemo) return false;
      if (report.ownerId == ownerId) return false;
      if (normalizedCategory != null &&
          normalizedCategory.isNotEmpty &&
          report.category.toLowerCase() != normalizedCategory) {
        return false;
      }
      if (normalizedQuery == null || normalizedQuery.isEmpty) return true;
      final searchable =
          '${report.title} ${report.description} ${report.category} '
                  '${report.color ?? ''} ${report.locationLabel ?? ''}'
              .toLowerCase();
      return searchable.contains(normalizedQuery);
    });

    return [for (final report in filtered) await toReportCard(session, report)];
  }

  Future<List<ReportCard>> mine(Session session) async {
    final ownerId = session.authenticated!.authUserId;
    final rows = await ItemReport.db.find(
      session,
      where: (t) => t.ownerId.equals(ownerId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 80,
    );
    return [for (final report in rows) await toReportCard(session, report)];
  }

  Future<String?> getProofDetail(Session session, int reportId) async {
    final ownerId = session.authenticated!.authUserId;
    final report = await ItemReport.db.findById(session, reportId);
    if (report == null || report.ownerId != ownerId) {
      return null;
    }
    return report.proofDetail;
  }

  Future<ReportCard?> updateStatus(
    Session session,
    int reportId,
    ReportStatus status,
  ) async {
    final ownerId = session.authenticated!.authUserId;
    final updated = await session.db.transaction((tx) async {
      await session.db.unsafeQuery(
        'SELECT id FROM item_report WHERE id = $reportId FOR UPDATE',
        transaction: tx,
      );
      final report = await ItemReport.db.findById(
        session,
        reportId,
        transaction: tx,
      );
      if (report == null || report.ownerId != ownerId) return null;
      if (report.kind == ReportKind.found &&
          (status == ReportStatus.returned || report.reservedClaimId != null)) {
        throw ArgumentError('Use ownership verification to confirm handover.');
      }
      return ItemReport.db.updateRow(
        session,
        report.copyWith(status: status),
        transaction: tx,
      );
    });
    if (updated == null) return null;
    await session.caches.local.invalidateGroup(matchCacheGroup);
    return toReportCard(session, updated);
  }

  Future<bool> close(Session session, int reportId) async {
    final updated = await updateStatus(session, reportId, ReportStatus.closed);
    return updated != null;
  }

  void _assertOwnedPhotoPath(UuidValue ownerId, String photoPath) {
    if (!photoPath.startsWith('reports/$ownerId/') ||
        photoPath.contains('..')) {
      throw ArgumentError(
        'The uploaded photo does not belong to your account.',
      );
    }
  }

  String _mimeTypeForPath(String path) {
    final lower = path.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.webp')) return 'image/webp';
    return 'image/jpeg';
  }

  String? _nullIfBlank(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}

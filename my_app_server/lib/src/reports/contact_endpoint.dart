import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

class ContactEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<ContactCard> send(
    Session session, {
    required int reportId,
    required String message,
  }) async {
    final requesterId = session.authenticated!.authUserId;
    final cleanMessage = message.trim();
    if (cleanMessage.length < 8 || cleanMessage.length > 500) {
      throw ArgumentError('Write a message between 8 and 500 characters.');
    }

    final report = await ItemReport.db.findById(session, reportId);
    final recipientId = report?.ownerId;
    if (report == null ||
        report.isDemo ||
        report.status != ReportStatus.active) {
      throw ArgumentError('This item report is no longer active.');
    }
    if (recipientId == null || recipientId == requesterId) {
      throw ArgumentError('You cannot contact yourself about this report.');
    }

    final existing = await ContactRequest.db.find(
      session,
      where: (t) =>
          t.reportId.equals(reportId) &
          t.requesterId.equals(requesterId) &
          (t.status.equals(ContactStatus.pending) |
              t.status.equals(ContactStatus.accepted)),
      limit: 1,
    );
    if (existing.isNotEmpty) {
      throw ArgumentError('You already have an active request for this item.');
    }

    final request = await ContactRequest.db.insertRow(
      session,
      ContactRequest(
        reportId: reportId,
        requesterId: requesterId,
        recipientId: recipientId,
        message: cleanMessage,
        status: ContactStatus.pending,
      ),
    );
    return _toCard(request, report, isIncoming: false);
  }

  Future<List<ContactCard>> listMine(Session session) async {
    final userId = session.authenticated!.authUserId;
    final incoming = await ContactRequest.db.find(
      session,
      where: (t) => t.recipientId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
    final outgoing = await ContactRequest.db.find(
      session,
      where: (t) => t.requesterId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );

    final reportIds = <int>{
      for (final r in incoming) r.reportId,
      for (final r in outgoing) r.reportId,
    };
    final reportsById = <int, ItemReport>{};
    if (reportIds.isNotEmpty) {
      final reports = await ItemReport.db.find(
        session,
        where: (t) => t.id.inSet(reportIds),
      );
      for (final report in reports) {
        if (report.id != null) {
          reportsById[report.id!] = report;
        }
      }
    }

    final cards = <ContactCard>[
      for (final request in incoming)
        _toCard(request, reportsById[request.reportId], isIncoming: true),
      for (final request in outgoing)
        _toCard(request, reportsById[request.reportId], isIncoming: false),
    ];
    cards.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return cards;
  }

  Future<ContactCard> respond(
    Session session, {
    required int requestId,
    required bool accept,
    required String reply,
  }) async {
    final recipientId = session.authenticated!.authUserId;
    final request = await ContactRequest.db.findById(session, requestId);
    if (request == null || request.recipientId != recipientId) {
      throw ArgumentError('Contact request not found.');
    }
    if (request.status != ContactStatus.pending) {
      throw ArgumentError('This contact request has already been answered.');
    }
    final cleanReply = reply.trim();
    if (cleanReply.length > 500) {
      throw ArgumentError('Keep the reply under 500 characters.');
    }

    final updated = await ContactRequest.db.updateRow(
      session,
      request.copyWith(
        status: accept ? ContactStatus.accepted : ContactStatus.declined,
        reply: cleanReply.isEmpty ? null : cleanReply,
      ),
    );
    final report = await ItemReport.db.findById(session, request.reportId);
    return _toCard(updated, report, isIncoming: true);
  }

  Future<List<ContactMessageCard>> listMessages(
    Session session,
    int requestId,
  ) async {
    final userId = session.authenticated!.authUserId;
    final request = await _requireAcceptedParticipant(
      session,
      requestId,
      userId,
    );

    final rows = await ContactMessage.db.find(
      session,
      where: (t) => t.requestId.equals(request.id!),
      orderBy: (t) => t.createdAt.asc(),
      limit: 100,
    );

    return [
      for (final row in rows)
        ContactMessageCard(
          id: row.id!,
          requestId: row.requestId,
          message: row.message,
          isMine: row.senderId == userId,
          createdAt: row.createdAt,
        ),
    ];
  }

  Future<ContactMessageCard> sendMessage(
    Session session, {
    required int requestId,
    required String message,
  }) async {
    final userId = session.authenticated!.authUserId;
    final request = await _requireAcceptedParticipant(
      session,
      requestId,
      userId,
    );

    final clean = message.trim();
    if (clean.isEmpty || clean.length > 500) {
      throw ArgumentError('Write a message between 1 and 500 characters.');
    }

    final saved = await ContactMessage.db.insertRow(
      session,
      ContactMessage(
        requestId: request.id!,
        senderId: userId,
        message: clean,
      ),
    );
    return ContactMessageCard(
      id: saved.id!,
      requestId: saved.requestId,
      message: saved.message,
      isMine: true,
      createdAt: saved.createdAt,
    );
  }

  Future<ContactRequest> _requireAcceptedParticipant(
    Session session,
    int requestId,
    UuidValue userId,
  ) async {
    final request = await ContactRequest.db.findById(session, requestId);
    if (request == null ||
        (request.requesterId != userId && request.recipientId != userId)) {
      throw ArgumentError('Contact conversation not found.');
    }
    if (request.status != ContactStatus.accepted) {
      throw ArgumentError(
        'Messages are available once the contact request is accepted.',
      );
    }
    return request;
  }

  ContactCard _toCard(
    ContactRequest request,
    ItemReport? report, {
    required bool isIncoming,
  }) => ContactCard(
    id: request.id!,
    reportId: request.reportId,
    reportTitle: report?.title ?? 'Item report',
    message: request.message,
    reply: request.reply,
    status: request.status,
    isIncoming: isIncoming,
    createdAt: request.createdAt,
    reportKind: report?.kind,
    reportStatus: report?.status,
  );
}

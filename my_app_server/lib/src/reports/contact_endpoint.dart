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
    if (report == null || report.status != ReportStatus.active) {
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
          t.status.equals(ContactStatus.pending),
      limit: 1,
    );
    if (existing.isNotEmpty) {
      throw ArgumentError('You already have a pending request for this item.');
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
    return _toCard(request, report.title, isIncoming: false);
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
    final cards = <ContactCard>[];
    for (final request in incoming) {
      cards.add(await _cardForRequest(session, request, isIncoming: true));
    }
    for (final request in outgoing) {
      cards.add(await _cardForRequest(session, request, isIncoming: false));
    }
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
    return _toCard(updated, report?.title ?? 'Item report', isIncoming: true);
  }

  Future<ContactCard> _cardForRequest(
    Session session,
    ContactRequest request, {
    required bool isIncoming,
  }) async {
    final report = await ItemReport.db.findById(session, request.reportId);
    return _toCard(
      request,
      report?.title ?? 'Item report',
      isIncoming: isIncoming,
    );
  }

  ContactCard _toCard(
    ContactRequest request,
    String reportTitle, {
    required bool isIncoming,
  }) => ContactCard(
    id: request.id!,
    reportId: request.reportId,
    reportTitle: reportTitle,
    message: request.message,
    reply: request.reply,
    status: request.status,
    isIncoming: isIncoming,
    createdAt: request.createdAt,
  );
}

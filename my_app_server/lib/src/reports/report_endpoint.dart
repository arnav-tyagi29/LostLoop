import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../ai/ai_service.dart';
import '../generated/protocol.dart';

class ReportEndpoint extends Endpoint {
  static const _ai = MockAiService();

  @override
  bool get requireLogin => true;

  Future<ReportUploadTarget> getUploadTarget(
    Session session,
    String fileExtension,
  ) async {
    final extension = fileExtension.toLowerCase().replaceAll('.', '');
    if (!const {'jpg', 'jpeg', 'png', 'webp'}.contains(extension)) {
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
      if (!photoPath.startsWith('reports/$ownerId/')) {
        throw ArgumentError(
          'The uploaded photo does not belong to your account.',
        );
      }
      final verified = await session.storage.verifyUpload(
        storageId: 'private',
        path: photoPath,
      );
      if (!verified)
        throw ArgumentError('The photo upload could not be verified.');
    }

    final report = await ItemReport.db.insertRow(
      session,
      ItemReport(
        ownerId: ownerId,
        kind: kind,
        title: cleanTitle,
        description: cleanDescription,
        category: cleanCategory,
        color: color?.trim().isEmpty ?? true ? null : color!.trim(),
        locationLabel: locationLabel?.trim().isEmpty ?? true
            ? null
            : locationLabel!.trim(),
        occurredAt: occurredAt,
        photoPath: photoPath,
        proofDetail: proofDetail?.trim().isEmpty ?? true
            ? null
            : proofDetail!.trim(),
        status: ReportStatus.active,
        embedding: _ai.embedText(
          '$cleanTitle $cleanDescription $cleanCategory ${color ?? ''}',
        ),
      ),
    );

    return _toCard(session, report);
  }

  Future<List<ReportCard>> browse(
    Session session, {
    ReportKind? kind,
    String? query,
  }) async {
    final rows = kind == null
        ? await ItemReport.db.find(
            session,
            where: (t) => t.status.equals(ReportStatus.active),
            orderBy: (t) => t.createdAt.desc(),
            limit: 60,
          )
        : await ItemReport.db.find(
            session,
            where: (t) =>
                t.status.equals(ReportStatus.active) & t.kind.equals(kind),
            orderBy: (t) => t.createdAt.desc(),
            limit: 60,
          );

    final ownerId = session.authenticated!.authUserId;
    final normalizedQuery = query?.trim().toLowerCase();
    final filtered = rows.where((report) {
      if (report.ownerId == ownerId) return false;
      if (normalizedQuery == null || normalizedQuery.isEmpty) return true;
      final searchable =
          '${report.title} ${report.description} ${report.category} ${report.color ?? ''}'
              .toLowerCase();
      return searchable.contains(normalizedQuery);
    });

    return [for (final report in filtered) await _toCard(session, report)];
  }

  Future<List<ReportCard>> mine(Session session) async {
    final ownerId = session.authenticated!.authUserId;
    final rows = await ItemReport.db.find(
      session,
      where: (t) => t.ownerId.equals(ownerId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 60,
    );
    return [for (final report in rows) await _toCard(session, report)];
  }

  Future<bool> close(Session session, int reportId) async {
    final ownerId = session.authenticated!.authUserId;
    final report = await ItemReport.db.findById(session, reportId);
    if (report == null || report.ownerId != ownerId) return false;
    await ItemReport.db.updateRow(
      session,
      report.copyWith(status: ReportStatus.closed),
    );
    return true;
  }

  Future<ReportCard> _toCard(Session session, ItemReport report) async {
    String? photoUrl;
    final photoPath = report.photoPath;
    if (photoPath != null) {
      final url = await session.storage.temporaryDownloadUrl(
        storageId: 'private',
        path: photoPath,
      );
      photoUrl = url.toString();
    }

    return ReportCard(
      id: report.id!,
      kind: report.kind,
      title: report.title,
      description: report.description,
      category: report.category,
      color: report.color,
      locationLabel: report.locationLabel,
      photoUrl: photoUrl,
      createdAt: report.createdAt,
    );
  }
}

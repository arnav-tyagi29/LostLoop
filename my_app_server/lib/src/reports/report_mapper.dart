import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

Future<ReportCard> toReportCard(Session session, ItemReport report) async {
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
    occurredAt: report.occurredAt,
    status: report.status,
    aiAttributes: report.aiAttributes,
  );
}

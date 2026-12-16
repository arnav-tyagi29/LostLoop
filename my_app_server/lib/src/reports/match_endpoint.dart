import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../ai/ai_service.dart';
import '../generated/protocol.dart';

class MatchEndpoint extends Endpoint {
  static const _ai = MockAiService();

  @override
  bool get requireLogin => true;

  Future<List<MatchSuggestion>> suggestions(
    Session session,
    int reportId,
  ) async {
    final ownerId = session.authenticated!.authUserId;
    final report = await ItemReport.db.findById(session, reportId);
    if (report == null || report.ownerId != ownerId) return [];

    final cacheKey = 'lostloop.matches.$reportId';
    final cached = await session.caches.global.get<List<MatchSuggestion>>(
      cacheKey,
    );
    if (cached != null) return cached;

    final oppositeKind = report.kind == ReportKind.lost
        ? ReportKind.found
        : ReportKind.lost;
    final candidates = await ItemReport.db.find(
      session,
      where: (t) =>
          t.status.equals(ReportStatus.active) & t.kind.equals(oppositeKind),
      orderBy: (t) => t.createdAt.desc(),
      limit: 60,
    );

    final results = <MatchSuggestion>[];
    for (final candidate in candidates) {
      if (candidate.ownerId == ownerId) continue;
      final score = _ai.similarity(report, candidate);
      if (score < 0.12) continue;
      results.add(
        MatchSuggestion(
          report: await _toCard(session, candidate),
          score: score,
          explanation: _ai.explainMatch(report, candidate),
        ),
      );
    }
    results.sort((a, b) => b.score.compareTo(a.score));
    final topResults = results.take(5).toList();
    await session.caches.global.put(
      cacheKey,
      topResults,
      lifetime: const Duration(minutes: 1),
    );
    return topResults;
  }

  Future<ReportCard> _toCard(Session session, ItemReport report) async {
    String? photoUrl;
    final photoPath = report.photoPath;
    if (photoPath != null) {
      photoUrl = (await session.storage.temporaryDownloadUrl(
        storageId: 'private',
        path: photoPath,
      )).toString();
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

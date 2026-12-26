import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../ai/ai_service.dart';
import '../generated/protocol.dart';
import 'report_endpoint.dart';
import 'report_mapper.dart';

class MatchEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<MatchSuggestion>> suggestions(
    Session session,
    int reportId, {
    bool forceRefresh = false,
  }) async {
    final ownerId = session.authenticated!.authUserId;
    final report = await ItemReport.db.findById(session, reportId);
    if (report == null || report.ownerId != ownerId) return [];

    final cacheKey = 'lostloop.matches.$reportId';
    if (!forceRefresh) {
      final cached = await session.caches.local.get<List<MatchSuggestion>>(
        cacheKey,
      );
      if (cached != null) return cached;
    }

    final oppositeKind = report.kind == ReportKind.lost
        ? ReportKind.found
        : ReportKind.lost;
    final candidates = await ItemReport.db.find(
      session,
      where: (t) =>
          t.status.equals(ReportStatus.active) & t.kind.equals(oppositeKind),
      orderBy: (t) => t.createdAt.desc(),
      limit: 80,
    );

    final ai = AiServiceFactory.forSession(session);
    final results = <MatchSuggestion>[];
    for (final candidate in candidates) {
      if (candidate.ownerId == ownerId || candidate.isDemo) continue;
      final score = ai.similarity(report, candidate);
      if (score < 0.12) continue;
      results.add(
        MatchSuggestion(
          report: await toReportCard(session, candidate),
          score: score,
          explanation: await ai.explainMatch(report, candidate),
        ),
      );
    }

    results.sort((a, b) => b.score.compareTo(a.score));
    final topResults = results.take(8).toList();
    await session.caches.local.put(
      cacheKey,
      topResults,
      group: ReportEndpoint.matchCacheGroup,
      lifetime: const Duration(minutes: 2),
    );
    return topResults;
  }
}

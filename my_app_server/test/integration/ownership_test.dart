import 'package:my_app_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Ownership verification', (session, endpoints) {
    final finder = session.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa',
        {},
      ),
    );
    final a = session.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb',
        {},
      ),
    );
    final b = session.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'cccccccc-cccc-4ccc-8ccc-cccccccccccc',
        {},
      ),
    );
    final outsider = session.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'dddddddd-dddd-4ddd-8ddd-dddddddddddd',
        {},
      ),
    );

    test(
      'private questions, competing claims and authorized handover',
      () async {
        final report = await endpoints.report.create(
          finder,
          kind: ReportKind.found,
          title: 'Black backpack',
          description: 'Found at library',
          category: 'Bag',
          verificationQuestions: [
            VerificationQuestion(
              question: 'What sticker?',
              expectedAnswer: 'Spider-Man',
            ),
          ],
        );
        final questions = await endpoints.ownership.questions(a, report.id);
        expect(questions.single.expectedAnswer, isNull);
        await expectLater(
          endpoints.ownership.submit(
            finder,
            reportId: report.id,
            answers: ['Spider-Man'],
          ),
          throwsArgumentError,
        );
        final first = await endpoints.ownership.submit(
          a,
          reportId: report.id,
          answers: ['Wrong'],
        );
        final second = await endpoints.ownership.submit(
          b,
          reportId: report.id,
          answers: [' spider man '],
        );
        expect(first.status, OwnershipStatus.pending);
        expect(second.status, OwnershipStatus.pending);
        expect(second.questions.single.expectedAnswer, isNull);
        await expectLater(
          endpoints.ownership.submit(a, reportId: report.id, answers: ['x']),
          throwsArgumentError,
        );
        await expectLater(
          endpoints.ownership.forFinder(a, report.id),
          throwsArgumentError,
        );
        await expectLater(
          endpoints.ownership.timeline(outsider, first.id),
          throwsArgumentError,
        );
        await expectLater(
          endpoints.ownership.review(a, claimId: first.id, action: 'approve'),
          throwsArgumentError,
        );
        await expectLater(
          endpoints.ownership.review(
            finder,
            claimId: second.id,
            action: 'approve',
          ),
          throwsArgumentError,
        );
        final reviewA = await endpoints.ownership.review(
          finder,
          claimId: first.id,
          action: 'review',
        );
        final reviewB = await endpoints.ownership.review(
          finder,
          claimId: second.id,
          action: 'review',
        );
        expect(reviewA.score, 0);
        expect(reviewB.score, 100);
        await endpoints.ownership.review(
          finder,
          claimId: first.id,
          action: 'reject',
        );
        final rejected = (await endpoints.ownership.mine(a)).single;
        expect(rejected.questions.single.expectedAnswer, isNull);
        final approved = await endpoints.ownership.review(
          finder,
          claimId: second.id,
          action: 'approve',
        );
        expect(approved.status, OwnershipStatus.approved);
        await expectLater(
          endpoints.ownership.review(b, claimId: second.id, action: 'return'),
          throwsArgumentError,
        );
        final returned = await endpoints.ownership.review(
          finder,
          claimId: second.id,
          action: 'return',
        );
        expect(returned.status, OwnershipStatus.returned);
        expect(await endpoints.ownership.timeline(b, second.id), isNotEmpty);
      },
    );

    test(
      'additional information requires the claimant and resets review',
      () async {
        final report = await endpoints.report.create(
          finder,
          kind: ReportKind.found,
          title: 'Phone',
          description: 'Found at cafe',
          category: 'Phone',
          verificationQuestions: [
            VerificationQuestion(
              question: 'What case?',
              expectedAnswer: 'Green',
            ),
          ],
        );
        final claim = await endpoints.ownership.submit(
          a,
          reportId: report.id,
          answers: ['Blue'],
        );
        await endpoints.ownership.review(
          finder,
          claimId: claim.id,
          action: 'review',
        );
        final requested = await endpoints.ownership.review(
          finder,
          claimId: claim.id,
          action: 'request',
          requestMessage: 'Please check the case color.',
        );
        expect(requested.status, OwnershipStatus.verificationRequested);
        await expectLater(
          endpoints.ownership.respond(b, claimId: claim.id, answers: ['Green']),
          throwsArgumentError,
        );
        final response = await endpoints.ownership.respond(
          a,
          claimId: claim.id,
          answers: ['Green'],
        );
        expect(response.status, OwnershipStatus.underReview);
        expect(response.questions.single.expectedAnswer, isNull);
      },
    );

    test('limits claim attempts per account', () async {
      final limited = session.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          'eeeeeeee-eeee-4eee-8eee-eeeeeeeeeeee',
          {},
        ),
      );
      for (var i = 0; i < 11; i++) {
        final report = await endpoints.report.create(
          finder,
          kind: ReportKind.found,
          title: 'Item $i',
          description: 'Found at cafe',
          category: 'Other',
        );
        final submit = endpoints.ownership.submit(
          limited,
          reportId: report.id,
          answers: [],
        );
        if (i == 10) {
          await expectLater(submit, throwsArgumentError);
        } else {
          await submit;
        }
      }
    });

    test('concurrent approvals reserve only one claim', () async {
      final report = await endpoints.report.create(
        finder,
        kind: ReportKind.found,
        title: 'Keys',
        description: 'Found at cafe',
        category: 'Keys',
      );
      final x = await endpoints.ownership.submit(
        a,
        reportId: report.id,
        answers: [],
      );
      final y = await endpoints.ownership.submit(
        b,
        reportId: report.id,
        answers: [],
      );
      await endpoints.ownership.review(finder, claimId: x.id, action: 'review');
      await endpoints.ownership.review(finder, claimId: y.id, action: 'review');
      Future<bool> approve(int id) async {
        try {
          await endpoints.ownership.review(
            finder,
            claimId: id,
            action: 'approve',
          );
          return true;
        } on ArgumentError {
          return false;
        }
      }

      final results = await Future.wait([approve(x.id), approve(y.id)]);
      expect(results.where((v) => v), hasLength(1));
    });
  }, rollbackDatabase: RollbackDatabase.disabled);
}

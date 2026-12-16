import 'package:my_app_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  const userAId = '11111111-1111-4111-8111-111111111111';
  const userBId = '22222222-2222-4222-8222-222222222222';
  const userCId = '33333333-3333-4333-8333-333333333333';

  withServerpod('Given LostLoop endpoints', (sessionBuilder, endpoints) {
    final userA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(userAId, {}),
    );
    final userB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(userBId, {}),
    );
    final userC = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(userCId, {}),
    );
    final unauthed = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.unauthenticated(),
    );

    test(
      'when calling protected endpoints unauthenticated then throws ServerpodUnauthenticatedException',
      () async {
        await expectLater(
          endpoints.report.mine(unauthed),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.match.suggestions(unauthed, 1, forceRefresh: false),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.contact.listMine(unauthed),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      },
    );

    test(
      'when creating reports then browse excludes caller reports, filters by category/query, and protects proofDetail',
      () async {
        final lost = await endpoints.report.create(
          userA,
          kind: ReportKind.lost,
          title: 'Navy Hydro Bottle',
          description: 'Stainless insulated bottle left on bench',
          category: 'Bottle',
          color: 'Navy',
          locationLabel: 'North Quad',
          occurredAt: DateTime.utc(2026, 12, 15),
          proofDetail: 'Fox sticker on bottom',
        );

        await endpoints.report.create(
          userB,
          kind: ReportKind.found,
          title: 'Silver Keychain',
          description: 'Two brass keys on silver ring',
          category: 'Keys',
          color: 'Silver',
          locationLabel: 'Cafeteria',
        );

        final aBrowse = await endpoints.report.browse(userA);
        expect(aBrowse.map((r) => r.title), ['Silver Keychain']);

        final bBottleBrowse = await endpoints.report.browse(
          userB,
          kind: ReportKind.lost,
          category: 'Bottle',
          query: 'quad',
        );
        expect(bBottleBrowse, hasLength(1));
        expect(bBottleBrowse.first.id, lost.id);

        expect(
          await endpoints.report.getProofDetail(userA, lost.id),
          'Fox sticker on bottom',
        );
        expect(
          await endpoints.report.getProofDetail(userB, lost.id),
          isNull,
        );
      },
    );

    test(
      'when requesting upload target with invalid extension or assisting draft then enforces validation and returns AI draft',
      () async {
        await expectLater(
          endpoints.report.getUploadTarget(userA, 'exe'),
          throwsArgumentError,
        );

        final target = await endpoints.report.getUploadTarget(userA, 'png');
        expect(target.path, endsWith('.png'));
        expect(target.uploadDescription, isNotEmpty);

        final draft = await endpoints.report.assistDraft(
          userA,
          kind: ReportKind.lost,
          title: 'Black wallet',
          description: 'left near train station',
        );
        expect(draft.suggestedCategory, 'Wallet');
        expect(draft.suggestedDescription, isNotEmpty);
      },
    );

    test(
      'when opposite-kind reports exist then match suggestions rank matches, include disclaimer, and refresh on new report',
      () async {
        final lostWallet = await endpoints.report.create(
          userA,
          kind: ReportKind.lost,
          title: 'Black leather wallet',
          description: 'Bifold wallet with transit pass inside',
          category: 'Wallet',
          color: 'Black',
          locationLabel: 'Central Station',
        );

        final initialMatches = await endpoints.match.suggestions(
          userA,
          lostWallet.id,
          forceRefresh: false,
        );
        expect(initialMatches, isEmpty);

        await endpoints.report.create(
          userB,
          kind: ReportKind.found,
          title: 'Black bifold wallet',
          description: 'Leather wallet with transit card found at platform 2',
          category: 'Wallet',
          color: 'Black',
          locationLabel: 'Central Station',
        );

        await endpoints.report.create(
          userB,
          kind: ReportKind.found,
          title: 'Yellow umbrella',
          description: 'Compact folding umbrella',
          category: 'Accessories',
          color: 'Yellow',
          locationLabel: 'Library',
        );

        final refreshedMatches = await endpoints.match.suggestions(
          userA,
          lostWallet.id,
          forceRefresh: false,
        );
        expect(refreshedMatches, isNotEmpty);
        expect(refreshedMatches.first.report.title, 'Black bifold wallet');
        expect(
          refreshedMatches.first.explanation.toLowerCase(),
          contains('suggestion'),
        );
      },
    );

    test(
      'when contact request is sent and accepted then both users can message in-app and owner can mark returned',
      () async {
        final foundBottle = await endpoints.report.create(
          userB,
          kind: ReportKind.found,
          title: 'Green insulated flask',
          description: 'Found near library entrance',
          category: 'Bottle',
          color: 'Green',
          locationLabel: 'Library',
        );

        await expectLater(
          endpoints.contact.send(
            userB,
            reportId: foundBottle.id,
            message: 'This is my own report test.',
          ),
          throwsArgumentError,
        );

        final request = await endpoints.contact.send(
          userA,
          reportId: foundBottle.id,
          message: 'I lost my green flask there yesterday—it has a dent.',
        );
        expect(request.status, ContactStatus.pending);

        await expectLater(
          endpoints.contact.listMessages(userA, request.id),
          throwsArgumentError,
        );

        final accepted = await endpoints.contact.respond(
          userB,
          requestId: request.id,
          accept: true,
          reply: 'Yes, there is a dent on the side! Meet at library desk?',
        );
        expect(accepted.status, ContactStatus.accepted);
        expect(accepted.reply, contains('library desk'));

        final msgFromA = await endpoints.contact.sendMessage(
          userA,
          requestId: request.id,
          message: 'Thank you! I can come by at 4pm.',
        );
        expect(msgFromA.isMine, isTrue);

        final bMessages = await endpoints.contact.listMessages(
          userB,
          request.id,
        );
        expect(bMessages, hasLength(1));
        expect(bMessages.first.isMine, isFalse);
        expect(bMessages.first.message, contains('4pm'));

        await expectLater(
          endpoints.contact.listMessages(userC, request.id),
          throwsArgumentError,
        );

        final returned = await endpoints.report.updateStatus(
          userB,
          foundBottle.id,
          ReportStatus.returned,
        );
        expect(returned?.status, ReportStatus.returned);

        final activeBrowse = await endpoints.report.browse(userA);
        expect(activeBrowse.where((r) => r.id == foundBottle.id), isEmpty);
      },
    );
  });
}

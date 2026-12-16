import 'dart:typed_data';

import 'package:my_app_server/src/ai/ai_service.dart';
import 'package:my_app_server/src/generated/protocol.dart';
import 'package:test/test.dart';

void main() {
  const ai = MockAiService();

  group('Given MockAiService', () {
    test(
      'when analyzing a photo with a hint then returns category, color, and disclaimer',
      () async {
        final pngHeader = Uint8List.fromList([
          0x89,
          0x50,
          0x4E,
          0x47,
          0x0D,
          0x0A,
          0x1A,
          0x0A,
          1,
          2,
          3,
          4,
        ]);

        final draft = await ai.analyzePhoto(
          kind: ReportKind.found,
          imageBytes: pngHeader,
          mimeType: 'image/png',
          hint: 'navy blue hydro flask bottle',
        );

        expect(draft.suggestedCategory, 'Bottle');
        expect(draft.suggestedColor, 'Navy');
        expect(draft.attributes['imageFormat'], 'PNG');
        expect(draft.disclaimer.toLowerCase(), contains('review'));
      },
    );

    test(
      'when assisting a rough description then fills missing category and polishes text',
      () async {
        final draft = await ai.assistDescription(
          kind: ReportKind.lost,
          title: 'Black leather wallet',
          description: 'dropped near central library desk',
          locationLabel: 'Central Library',
        );

        expect(draft.suggestedCategory, 'Wallet');
        expect(draft.suggestedColor, 'Black');
        expect(draft.suggestedDescription, contains('Central Library'));
      },
    );

    test(
      'when comparing similar lost and found reports then scores higher than unrelated reports and includes suggestion disclaimer',
      () async {
        final lostBottle = ItemReport(
          kind: ReportKind.lost,
          title: 'Blue insulated bottle',
          description: 'Matte navy stainless steel water bottle with dent',
          category: 'Bottle',
          color: 'Navy',
          locationLabel: 'Science Library',
          status: ReportStatus.active,
        );
        final foundBottle = ItemReport(
          kind: ReportKind.found,
          title: 'Navy steel flask',
          description: 'Found insulated navy water bottle near library',
          category: 'Bottle',
          color: 'Navy',
          locationLabel: 'Science Library',
          status: ReportStatus.active,
        );
        final foundKeys = ItemReport(
          kind: ReportKind.found,
          title: 'Silver car keys',
          description: 'Honda key fob with red lanyard',
          category: 'Keys',
          color: 'Silver',
          locationLabel: 'Gymnasium',
          status: ReportStatus.active,
        );

        final bottleScore = ai.similarity(lostBottle, foundBottle);
        final keyScore = ai.similarity(lostBottle, foundKeys);
        final explanation = await ai.explainMatch(lostBottle, foundBottle);

        expect(bottleScore, greaterThan(keyScore));
        expect(explanation.toLowerCase(), contains('suggestion'));
      },
    );
  });
}

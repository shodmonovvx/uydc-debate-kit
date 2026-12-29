import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uydc_debate_kit/main.dart' as kit;

void main() {
  testWidgets('Every level has unique, translated cards and navigation works', (
    tester,
  ) async {
    final data = await rootBundle.loadString('assets/debate_motions.json');
    final items = (jsonDecode(data)['items'] as List)
        .cast<Map<String, dynamic>>();
    expect(items.map((item) => item['id']).toSet(), hasLength(items.length));
    expect(
      items.map((item) => item['difficulty']).toSet(),
      equals(kit.levels.toSet()),
    );
    for (final item in items) {
      for (final lang in kit.labels.keys) {
        expect((item['motion'][lang] as String).trim(), isNotEmpty);
      }
    }

    await tester.pumpWidget(kit.DebateKit(items));
    expect(find.text(items.first['motion']['uz']), findsOneWidget);
    await tester.tap(find.text('Keyingi'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text(items[1]['motion']['en']), findsOneWidget);
    await tester.tap(find.text('Starter'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Advanced').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Previous'));
    await tester.pumpAndSettle();
    expect(find.text(items.last['motion']['en']), findsOneWidget);
  });
}

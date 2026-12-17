import 'package:flutter_country_flags/flutter_country_flags.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:example/main.dart';

void main() {
  testWidgets('demo app renders and resolves country input', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Flutter Country Flags Demo'), findsOneWidget);
    expect(find.text('Test Country Input'), findsOneWidget);
    expect(find.text('Country Picker'), findsOneWidget);
    expect(find.text('Country Flag Grid'), findsOneWidget);

    // Initial input is 'ir' which resolves to Iran.
    expect(find.textContaining('Resolved: Iran'), findsOneWidget);

    await tester.enterText(find.byType(EditableText).first, 'usa');
    await tester.pump();

    expect(find.textContaining('Resolved: United States'), findsOneWidget);
    expect(find.textContaining('USA'), findsWidgets);
  });

  testWidgets('picker opens and selects a country', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pick'));
    await tester.pumpAndSettle();

    final picker = find.byType(CountryFlagPicker);
    expect(picker, findsOneWidget);
    expect(find.text('Select Country'), findsOneWidget);

    await tester.enterText(
      find.descendant(of: picker, matching: find.byType(EditableText)),
      'germany',
    );
    await tester.pump();

    await tester.tap(
      find.descendant(of: picker, matching: find.text('Germany')),
    );
    await tester.pumpAndSettle();

    expect(picker, findsNothing);
    expect(find.textContaining('Germany'), findsWidgets);
  });
}

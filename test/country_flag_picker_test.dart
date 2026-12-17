import 'package:flutter_country_flags/flutter_country_flags.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('CountryFlagPicker', () {
    testWidgets('renders search field and country grid', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CountryFlagPicker(
              countries: const [Country.iran, Country.germany, Country.japan],
              onSelected: (_) {},
            ),
          ),
        ),
      );

      expect(find.text('Select Country'), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
      expect(find.byType(CountryFlagGrid), findsOneWidget);
      expect(find.byType(FlutterCountryFlags), findsNWidgets(3));
      expect(find.text('Iran'), findsOneWidget);
      expect(find.text('Germany'), findsOneWidget);
      expect(find.text('Japan'), findsOneWidget);
    });

    testWidgets('filters countries while typing', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CountryFlagPicker(
              countries: const [Country.iran, Country.germany, Country.japan],
              onSelected: (_) {},
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), 'ger');
      await tester.pump();

      expect(find.text('Germany'), findsOneWidget);
      expect(find.text('Iran'), findsNothing);
      expect(find.text('Japan'), findsNothing);
    });

    testWidgets('matches alpha-3 codes and aliases in search', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: CountryFlagPicker(onSelected: (_) {})),
        ),
      );

      await tester.enterText(find.byType(TextField), 'irn');
      await tester.pump();
      expect(find.text('Iran'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'usa');
      await tester.pump();
      expect(find.text('United States'), findsOneWidget);
    });

    testWidgets('shows empty state when nothing matches', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CountryFlagPicker(
              countries: const [Country.iran, Country.germany],
              onSelected: (_) {},
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), 'zzzz');
      await tester.pump();

      expect(find.text('No countries found'), findsOneWidget);
      expect(find.byType(CountryFlagGrid), findsNothing);
    });

    testWidgets('clears search with the clear button', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CountryFlagPicker(
              countries: const [Country.iran, Country.germany],
              onSelected: (_) {},
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), 'iran');
      await tester.pump();
      expect(find.text('Germany'), findsNothing);

      await tester.tap(find.byIcon(Icons.clear));
      await tester.pump();

      expect(find.text('Iran'), findsOneWidget);
      expect(find.text('Germany'), findsOneWidget);
    });

    testWidgets('reports selected country', (tester) async {
      Country? selected;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CountryFlagPicker(
              countries: const [Country.iran, Country.germany],
              onSelected: (country) => selected = country,
            ),
          ),
        ),
      );

      await tester.tap(find.text('Iran'));
      await tester.pump();

      expect(selected, Country.iran);
    });

    testWidgets('can hide search field and title', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CountryFlagPicker(
              countries: const [Country.iran],
              showSearch: false,
              title: '',
              onSelected: (_) {},
            ),
          ),
        ),
      );

      expect(find.byType(TextField), findsNothing);
      expect(find.text('Select Country'), findsNothing);
      expect(find.text('Iran'), findsOneWidget);
    });
  });

  group('showCountryFlagPicker', () {
    testWidgets('opens sheet, filters and returns the selected country', (
      tester,
    ) async {
      Country? result;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () async {
                  result = await showCountryFlagPicker(
                    context,
                    initialCountry: Country.iran,
                  );
                },
                child: const Text('Open picker'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open picker'));
      await tester.pumpAndSettle();

      expect(find.text('Select Country'), findsOneWidget);
      expect(find.byType(CountryFlagPicker), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'ger');
      await tester.pump();

      expect(find.text('Germany'), findsOneWidget);
      expect(find.text('Iran'), findsNothing);

      await tester.tap(find.text('Germany'));
      await tester.pumpAndSettle();

      expect(result, Country.germany);
      expect(find.byType(CountryFlagPicker), findsNothing);
    });

    testWidgets('returns null when dismissed', (tester) async {
      Country? result = Country.iran;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () async {
                  result = await showCountryFlagPicker(context);
                },
                child: const Text('Open picker'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open picker'));
      await tester.pumpAndSettle();
      expect(find.byType(CountryFlagPicker), findsOneWidget);

      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      navigator.pop();
      await tester.pumpAndSettle();

      expect(result, isNull);
      expect(find.byType(CountryFlagPicker), findsNothing);
    });

    testWidgets('supports custom options', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () {
                  showCountryFlagPicker(
                    context,
                    title: 'Pick a flag',
                    showSearch: false,
                    showNames: false,
                    crossAxisCount: 3,
                    isCircular: true,
                    countries: const [Country.iran, Country.japan],
                  );
                },
                child: const Text('Open picker'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open picker'));
      await tester.pumpAndSettle();

      expect(find.text('Pick a flag'), findsOneWidget);
      expect(find.byType(TextField), findsNothing);
      expect(find.byType(FlutterCountryFlags), findsNWidgets(2));
      expect(find.text('Iran'), findsNothing);
    });
  });
}

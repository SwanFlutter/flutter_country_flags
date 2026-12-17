import 'package:flutter_country_flags/flutter_country_flags.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) {
  return MaterialApp(home: Scaffold(body: child));
}

void main() {
  group('CountryFlagGrid', () {
    testWidgets('renders the provided countries with names', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const CountryFlagGrid(
            countries: [Country.iran, Country.germany, Country.japan],
          ),
        ),
      );

      expect(find.byType(FlutterCountryFlags), findsNWidgets(3));
      expect(find.text('Iran'), findsOneWidget);
      expect(find.text('Germany'), findsOneWidget);
      expect(find.text('Japan'), findsOneWidget);
    });

    testWidgets('can hide country names', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const CountryFlagGrid(
            countries: [Country.iran, Country.germany],
            showNames: false,
          ),
        ),
      );

      expect(find.byType(FlutterCountryFlags), findsNWidgets(2));
      expect(find.text('Iran'), findsNothing);
    });

    testWidgets('reports tapped country', (tester) async {
      Country? tapped;
      await tester.pumpWidget(
        _wrap(
          CountryFlagGrid(
            countries: const [Country.iran, Country.germany, Country.japan],
            onTap: (country) => tapped = country,
          ),
        ),
      );

      await tester.tap(find.text('Germany'));
      await tester.pump();

      expect(tapped, Country.germany);
    });

    testWidgets('highlights the selected country', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const CountryFlagGrid(
            countries: [Country.iran, Country.germany],
            selected: Country.iran,
          ),
        ),
      );

      final highlighted = tester
          .widgetList<Container>(find.byType(Container))
          .where(
            (container) =>
                container.decoration is BoxDecoration &&
                (container.decoration! as BoxDecoration).color != null &&
                (container.decoration! as BoxDecoration).borderRadius ==
                    BorderRadius.circular(8),
          );
      expect(highlighted.length, 1);
    });

    testWidgets('supports circular flags and custom sizing', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const CountryFlagGrid(
            countries: [Country.germany],
            isCircular: true,
            flagWidth: 40,
            flagHeight: 40,
            crossAxisCount: 2,
          ),
        ),
      );

      final image = tester.widget<Image>(find.byType(Image));
      expect(image.width, 40);
      expect(image.height, 40);
      final clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
      expect(clip.borderRadius, BorderRadius.circular(20));
    });

    testWidgets('defaults to all countries when list is empty', (tester) async {
      await tester.pumpWidget(_wrap(const CountryFlagGrid(crossAxisCount: 4)));

      final grid = tester.widget<GridView>(find.byType(GridView));
      expect(grid, isNotNull);
      // Some flags are built lazily; the first visible ones must exist.
      expect(find.byType(FlutterCountryFlags), findsWidgets);
      expect(find.byType(Image), findsWidgets);
    });

    testWidgets('supports scrolling through all countries', (tester) async {
      await tester.pumpWidget(_wrap(const CountryFlagGrid(crossAxisCount: 4)));

      await tester.scrollUntilVisible(
        find.text('Zimbabwe'),
        500,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Zimbabwe'), findsOneWidget);
    });
  });
}

import 'package:flutter_country_flags/flutter_country_flags.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('FlutterCountryFlags', () {
    testWidgets('renders the correct flag asset', (tester) async {
      await tester.pumpWidget(_wrap(const FlutterCountryFlags(country: 'ir')));

      final image = tester.widget<Image>(find.byType(Image));
      final provider = image.image as AssetImage;
      expect(provider.assetName, 'assets/ir.png');
      expect(provider.package, 'flutter_country_flags');
      expect(image.width, 50);
      expect(image.height, 35);
      expect(image.fit, BoxFit.cover);
      expect(image.semanticLabel, 'Iran');
    });

    testWidgets('accepts Country enum, alpha-3 and full name', (tester) async {
      for (final input in <dynamic>[Country.iran, 'IRN', 'Iran', 'irn']) {
        await tester.pumpWidget(_wrap(FlutterCountryFlags(country: input)));
        final provider =
            tester.widget<Image>(find.byType(Image)).image as AssetImage;
        expect(provider.assetName, 'assets/ir.png', reason: 'input: $input');
      }
    });

    testWidgets('supports special region flags', (tester) async {
      await tester.pumpWidget(
        _wrap(const FlutterCountryFlags(country: Country.england)),
      );
      final provider =
          tester.widget<Image>(find.byType(Image)).image as AssetImage;
      expect(provider.assetName, 'assets/gb-eng.png');
      expect(tester.widget<Image>(find.byType(Image)).semanticLabel, 'England');
    });

    testWidgets('applies custom size and fit', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const FlutterCountryFlags(
            country: Country.japan,
            width: 80,
            height: 60,
            fit: BoxFit.contain,
          ),
        ),
      );

      final image = tester.widget<Image>(find.byType(Image));
      expect(image.width, 80);
      expect(image.height, 60);
      expect(image.fit, BoxFit.contain);
    });

    testWidgets('uses circular border radius when isCircular is true', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const FlutterCountryFlags(
            country: Country.germany,
            width: 40,
            height: 40,
            isCircular: true,
          ),
        ),
      );

      final clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
      expect(clip.borderRadius, BorderRadius.circular(20));
    });

    testWidgets('uses borderRadius for rounded flags', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const FlutterCountryFlags(country: Country.germany, borderRadius: 12),
        ),
      );

      final clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
      expect(clip.borderRadius, BorderRadius.circular(12));
    });

    testWidgets('shows country name when requested', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const FlutterCountryFlags(
            country: Country.unitedStates,
            showCountryName: true,
            countryNameStyle: TextStyle(fontSize: 16),
          ),
        ),
      );

      expect(find.text('United States'), findsOneWidget);
      final text = tester.widget<Text>(find.text('United States'));
      expect(text.style?.fontSize, 16);
    });

    testWidgets('renders fallback for invalid input', (tester) async {
      await tester.pumpWidget(_wrap(const FlutterCountryFlags(country: 'xyz')));

      expect(find.byType(Image), findsNothing);
      expect(find.text('XYZ'), findsOneWidget);
    });

    testWidgets('renders custom fallback text', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const FlutterCountryFlags(
            country: 'not-a-country',
            fallbackText: 'Unknown',
          ),
        ),
      );

      expect(find.text('Unknown'), findsOneWidget);
    });

    testWidgets('renders N/A for empty input', (tester) async {
      await tester.pumpWidget(_wrap(const FlutterCountryFlags(country: '')));

      expect(find.text('N/A'), findsOneWidget);
    });

    testWidgets('renders fallback for unsupported input types', (tester) async {
      await tester.pumpWidget(_wrap(const FlutterCountryFlags(country: 42)));

      expect(find.text('N/A'), findsOneWidget);
    });

    testWidgets('applies border and shadow decorations', (tester) async {
      await tester.pumpWidget(
        _wrap(
          FlutterCountryFlags(
            country: Country.france,
            border: Border.all(color: Colors.black, width: 2),
            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
          ),
        ),
      );

      final containers = tester.widgetList<Container>(find.byType(Container));
      final decorated = containers.where(
        (container) =>
            container.foregroundDecoration != null &&
            container.decoration != null,
      );
      expect(decorated, isNotEmpty);
      final foreground = decorated.first.foregroundDecoration! as BoxDecoration;
      expect(foreground.border, isNotNull);
      final decoration = decorated.first.decoration! as BoxDecoration;
      expect(decoration.boxShadow, isNotNull);
      expect(decoration.boxShadow!.length, 1);
    });

    testWidgets('uses custom semantic label', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const FlutterCountryFlags(
            country: Country.china,
            semanticLabel: 'China flag',
          ),
        ),
      );

      expect(
        tester.widget<Image>(find.byType(Image)).semanticLabel,
        'China flag',
      );
    });
  });

  group('CountryFlag', () {
    testWidgets('uses standard flag ratio', (tester) async {
      await tester.pumpWidget(
        _wrap(const CountryFlag(country: Country.iran, size: 24)),
      );

      final image = tester.widget<Image>(find.byType(Image));
      expect(image.width, 24);
      expect(image.height, closeTo(16.8, 0.001));
    });

    testWidgets('uses default size', (tester) async {
      await tester.pumpWidget(_wrap(const CountryFlag(country: 'de')));

      final image = tester.widget<Image>(find.byType(Image));
      expect(image.width, 24);
      expect(image.height, closeTo(16.8, 0.001));
    });
  });

  group('CircularCountryFlag', () {
    testWidgets('renders a square circular flag', (tester) async {
      await tester.pumpWidget(
        _wrap(const CircularCountryFlag(country: Country.germany, size: 50)),
      );

      final image = tester.widget<Image>(find.byType(Image));
      expect(image.width, 50);
      expect(image.height, 50);
      final clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
      expect(clip.borderRadius, BorderRadius.circular(25));
    });
  });

  group('CountryFlagWithName', () {
    testWidgets('renders flag and display name', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const CountryFlagWithName(
            country: Country.unitedStates,
            flagWidth: 50,
            flagHeight: 35,
            textStyle: TextStyle(fontSize: 14),
          ),
        ),
      );

      final image = tester.widget<Image>(find.byType(Image));
      expect(image.width, 50);
      expect(image.height, 35);
      expect(find.text('United States'), findsOneWidget);
      final text = tester.widget<Text>(find.text('United States'));
      expect(text.style?.fontSize, 14);
    });
  });
}

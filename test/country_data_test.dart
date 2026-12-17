import 'dart:io';

import 'package:flutter_country_flags/flutter_country_flags.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Country data integrity', () {
    test('supports all 256 flags', () {
      expect(Country.values.length, 256);
      expect(Country.allCodes.length, 256);
      expect(Country.allNames.length, 256);
      expect(Country.allDisplayNames.length, 256);
    });

    test('every country has a unique code, name and display name', () {
      expect(Country.allCodes.toSet().length, Country.values.length);
      expect(Country.allNames.toSet().length, Country.values.length);
      expect(Country.allDisplayNames.toSet().length, Country.values.length);
    });

    test('every country has a matching PNG asset file', () {
      for (final country in Country.values) {
        final file = File('assets/${country.code.toLowerCase()}.png');
        expect(
          file.existsSync(),
          isTrue,
          reason: 'Missing asset for ${country.code} (${country.name})',
        );
      }
    });

    test('every country resolves from its own code, alpha-3 and name', () {
      for (final country in Country.values) {
        expect(Country.fromCode(country.code), country);
        expect(Country.fromName(country.name), country);
        expect(Country.fromAny(country), country);
        if (country.alpha3 != null) {
          expect(Country.fromAlpha3(country.alpha3!), country);
          expect(Country.fromCode(country.alpha3!), country);
        }
      }
    });

    test('alpha-3 codes are unique and well formed', () {
      final seen = <String>{};
      for (final country in Country.values) {
        final alpha3 = country.alpha3;
        if (alpha3 == null) continue;
        expect(alpha3, matches(RegExp(r'^[A-Z]{3}$')));
        expect(seen.add(alpha3), isTrue, reason: 'Duplicate alpha-3 $alpha3');
      }
      expect(seen.length, 251);
    });

    test('special regions have no alpha-3 code', () {
      for (final country in const [
        Country.england,
        Country.scotland,
        Country.wales,
        Country.northernIreland,
        Country.europeanUnion,
      ]) {
        expect(country.alpha3, isNull, reason: '${country.code} alpha3');
      }
    });

    test('legacy maps cover all countries and stay consistent', () {
      expect(countryMapping.length, 256);
      expect(countryMappings.length, 256);
      for (final country in Country.values) {
        expect(countryMapping[country.code], country.name);
        expect(countryMappings[country.name], country.code);
      }
      // Legacy entries that used different names still resolve.
      expect(
        CountryFlags.getCountryCode('democratic-republic-of-the-congo'),
        'CD',
      );
      expect(CountryFlags.getCountryCode('swaziland'), 'SZ');
    });

    test('all asset files are exposed through the Country enum', () {
      final assetCodes = Directory('assets')
          .listSync()
          .whereType<File>()
          .map((file) => file.uri.pathSegments.last)
          .where((name) => name.endsWith('.png'))
          .map((name) => name.replaceAll('.png', '').toUpperCase())
          .toSet();
      expect(assetCodes.length, 256);
      expect(assetCodes, Country.allCodes.toSet());
    });
  });
}

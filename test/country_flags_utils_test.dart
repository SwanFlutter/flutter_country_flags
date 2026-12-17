import 'package:flutter_country_flags/flutter_country_flags.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CountryFlags.resolve', () {
    test('resolves enum, codes, names and aliases', () {
      expect(CountryFlags.resolve(Country.iran), Country.iran);
      expect(CountryFlags.resolve('ir'), Country.iran);
      expect(CountryFlags.resolve('IRN'), Country.iran);
      expect(CountryFlags.resolve('iran'), Country.iran);
      expect(CountryFlags.resolve('Iran'), Country.iran);
      expect(CountryFlags.resolve('usa'), Country.unitedStates);
      expect(CountryFlags.resolve('uk'), Country.unitedKingdom);
      expect(CountryFlags.resolve('GB-ENG'), Country.england);
    });

    test('returns null for invalid input', () {
      expect(CountryFlags.resolve(null), isNull);
      expect(CountryFlags.resolve(''), isNull);
      expect(CountryFlags.resolve('   '), isNull);
      expect(CountryFlags.resolve('invalid'), isNull);
      expect(CountryFlags.resolve(123), isNull);
    });
  });

  group('CountryFlags.getCountryCode', () {
    test('supports alpha-2, alpha-3, names, aliases and special codes', () {
      expect(CountryFlags.getCountryCode('ir'), 'IR');
      expect(CountryFlags.getCountryCode('IR'), 'IR');
      expect(CountryFlags.getCountryCode('irn'), 'IR');
      expect(CountryFlags.getCountryCode('IRN'), 'IR');
      expect(CountryFlags.getCountryCode('iran'), 'IR');
      expect(CountryFlags.getCountryCode('Iran'), 'IR');
      expect(CountryFlags.getCountryCode('united states'), 'US');
      expect(CountryFlags.getCountryCode('United States'), 'US');
      expect(CountryFlags.getCountryCode('usa'), 'US');
      expect(CountryFlags.getCountryCode('uk'), 'GB');
      expect(CountryFlags.getCountryCode('uae'), 'AE');
      expect(CountryFlags.getCountryCode('gb-eng'), 'GB-ENG');
      expect(CountryFlags.getCountryCode('england'), 'GB-ENG');
      expect(CountryFlags.getCountryCode(Country.germany), 'DE');
    });

    test('returns null for unknown input', () {
      expect(CountryFlags.getCountryCode(''), isNull);
      expect(CountryFlags.getCountryCode('   '), isNull);
      expect(CountryFlags.getCountryCode('xyz'), isNull);
      expect(CountryFlags.getCountryCode('invalid'), isNull);
      expect(CountryFlags.getCountryCode(null), isNull);
    });
  });

  group('CountryFlags.getCountryName and getDisplayName', () {
    test('returns raw names for every code format', () {
      expect(CountryFlags.getCountryName('IR'), 'iran');
      expect(CountryFlags.getCountryName('ir'), 'iran');
      expect(CountryFlags.getCountryName('IRN'), 'iran');
      expect(CountryFlags.getCountryName('CN'), 'china');
      expect(CountryFlags.getCountryName('US'), 'united-states');
      expect(CountryFlags.getCountryName('GB-ENG'), 'england');
      expect(CountryFlags.getCountryName('XX'), isNull);
    });

    test('returns formatted display names', () {
      expect(CountryFlags.getDisplayName('us'), 'United States');
      expect(CountryFlags.getDisplayName('iran'), 'Iran');
      expect(CountryFlags.getDisplayName(Country.coteDivoire), "Côte d'Ivoire");
      expect(CountryFlags.getDisplayName('nope'), isNull);
    });
  });

  group('CountryFlags.getAlpha3', () {
    test('returns alpha-3 codes', () {
      expect(CountryFlags.getAlpha3('ir'), 'IRN');
      expect(CountryFlags.getAlpha3('iran'), 'IRN');
      expect(CountryFlags.getAlpha3(Country.unitedStates), 'USA');
      expect(CountryFlags.getAlpha3('GB-ENG'), isNull);
      expect(CountryFlags.getAlpha3('nope'), isNull);
    });
  });

  group('CountryFlags.getEmoji', () {
    test('returns flag emoji', () {
      expect(CountryFlags.getEmoji('ir'), '🇮🇷');
      expect(CountryFlags.getEmoji('de'), '🇩🇪');
      expect(CountryFlags.getEmoji('iran'), '🇮🇷');
      expect(CountryFlags.getEmoji('GB-ENG'), isNull);
      expect(CountryFlags.getEmoji('nope'), isNull);
    });
  });

  group('CountryFlags.flagAssetPath', () {
    test('returns lower-case asset path', () {
      expect(CountryFlags.flagAssetPath('IR'), 'assets/ir.png');
      expect(CountryFlags.flagAssetPath('irn'), 'assets/ir.png');
      expect(CountryFlags.flagAssetPath(Country.unitedStates), 'assets/us.png');
      expect(CountryFlags.flagAssetPath('england'), 'assets/gb-eng.png');
      expect(CountryFlags.flagAssetPath('invalid'), isNull);
      expect(CountryFlags.flagAssetPath(null), isNull);
    });
  });

  group('CountryFlags collections', () {
    test('getAllCountryCodes returns sorted codes', () {
      final codes = CountryFlags.getAllCountryCodes();
      expect(codes.length, 256);
      expect(codes, contains('IR'));
      expect(codes, contains('US'));
      expect(codes, contains('CN'));
      expect(codes, contains('GB-ENG'));
      expect(codes, orderedEquals([...codes]..sort()));
    });

    test('getAllCountryNames returns sorted names', () {
      final names = CountryFlags.getAllCountryNames();
      expect(names.length, 256);
      expect(names, contains('iran'));
      expect(names, orderedEquals([...names]..sort()));
    });

    test('legacy maps are complete', () {
      expect(countryMapping.length, 256);
      expect(countryMappings.length, 256);
      expect(countryMapping['CN'], 'china');
      expect(countryMappings['iran'], 'IR');
    });
  });

  group('CountryFlags.search', () {
    test('delegates to Country.search', () {
      expect(CountryFlags.search('iran').first, Country.iran);
      expect(CountryFlags.search(''), isEmpty);
    });
  });
}

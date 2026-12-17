import 'package:flutter_country_flags/flutter_country_flags.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Country.displayName', () {
    test('formats simple and multi-word names', () {
      expect(Country.iran.displayName, 'Iran');
      expect(Country.unitedStates.displayName, 'United States');
      expect(Country.unitedKingdom.displayName, 'United Kingdom');
      expect(Country.czechRepublic.displayName, 'Czech Republic');
      expect(Country.southAfrica.displayName, 'South Africa');
      expect(Country.england.displayName, 'England');
      expect(Country.europeanUnion.displayName, 'European Union');
    });

    test('keeps minor words lowercase except at the start', () {
      expect(
        Country.bosniaAndHerzegovina.displayName,
        'Bosnia and Herzegovina',
      );
      expect(Country.trinidadAndTobago.displayName, 'Trinidad and Tobago');
      expect(Country.antiguaAndBarbuda.displayName, 'Antigua and Barbuda');
    });

    test('uses overrides where automatic formatting is not enough', () {
      expect(Country.coteDivoire.displayName, "Côte d'Ivoire");
    });
  });

  group('Country.alpha3', () {
    test('returns ISO alpha-3 codes', () {
      expect(Country.iran.alpha3, 'IRN');
      expect(Country.unitedStates.alpha3, 'USA');
      expect(Country.unitedKingdom.alpha3, 'GBR');
      expect(Country.germany.alpha3, 'DEU');
      expect(Country.china.alpha3, 'CHN');
      expect(Country.southKorea.alpha3, 'KOR');
      expect(Country.northKorea.alpha3, 'PRK');
      expect(Country.russia.alpha3, 'RUS');
      expect(Country.vietnam.alpha3, 'VNM');
      expect(Country.kosovo.alpha3, 'XKX');
    });

    test('is null for special regions', () {
      expect(Country.england.alpha3, isNull);
      expect(Country.scotland.alpha3, isNull);
      expect(Country.wales.alpha3, isNull);
      expect(Country.northernIreland.alpha3, isNull);
      expect(Country.europeanUnion.alpha3, isNull);
    });
  });

  group('Country.emoji', () {
    test('builds regional indicator emoji from two-letter codes', () {
      expect(Country.iran.emoji, '🇮🇷');
      expect(Country.unitedStates.emoji, '🇺🇸');
      expect(Country.germany.emoji, '🇩🇪');
      expect(Country.japan.emoji, '🇯🇵');
      expect(Country.europeanUnion.emoji, '🇪🇺');
    });

    test('is null for special region codes', () {
      expect(Country.england.emoji, isNull);
      expect(Country.scotland.emoji, isNull);
      expect(Country.wales.emoji, isNull);
      expect(Country.northernIreland.emoji, isNull);
    });
  });

  group('Country.fromCode', () {
    test('finds by alpha-2 code regardless of case and whitespace', () {
      expect(Country.fromCode('IR'), Country.iran);
      expect(Country.fromCode('ir'), Country.iran);
      expect(Country.fromCode('  De '), Country.germany);
      expect(Country.fromCode('US'), Country.unitedStates);
    });

    test('finds by alpha-3 code', () {
      expect(Country.fromCode('IRN'), Country.iran);
      expect(Country.fromCode('usa'), Country.unitedStates);
      expect(Country.fromCode('DeU'), Country.germany);
      expect(Country.fromCode('gbr'), Country.unitedKingdom);
    });

    test('finds special region codes', () {
      expect(Country.fromCode('GB-ENG'), Country.england);
      expect(Country.fromCode('gb-sct'), Country.scotland);
      expect(Country.fromCode('GB-WLS'), Country.wales);
      expect(Country.fromCode('gb-nir'), Country.northernIreland);
      expect(Country.fromCode('EU'), Country.europeanUnion);
    });

    test('returns null for unknown or empty input', () {
      expect(Country.fromCode(''), isNull);
      expect(Country.fromCode('   '), isNull);
      expect(Country.fromCode('ZZ'), isNull);
      expect(Country.fromCode('ZZZ'), isNull);
      expect(Country.fromCode('invalid'), isNull);
    });
  });

  group('Country.fromAlpha3', () {
    test('finds by alpha-3 code', () {
      expect(Country.fromAlpha3('IRN'), Country.iran);
      expect(Country.fromAlpha3('irn'), Country.iran);
      expect(Country.fromAlpha3(' USA '), Country.unitedStates);
      expect(Country.fromAlpha3('JPN'), Country.japan);
    });

    test('returns null for unknown, empty or special codes', () {
      expect(Country.fromAlpha3(''), isNull);
      expect(Country.fromAlpha3('ZZZ'), isNull);
      expect(Country.fromAlpha3('IR'), isNull);
      expect(Country.fromAlpha3('GB-ENG'), isNull);
    });
  });

  group('Country.fromName', () {
    test('finds canonical and display names', () {
      expect(Country.fromName('iran'), Country.iran);
      expect(Country.fromName('Iran'), Country.iran);
      expect(Country.fromName('united-states'), Country.unitedStates);
      expect(Country.fromName('United States'), Country.unitedStates);
      expect(Country.fromName('  united  states  '), Country.unitedStates);
      expect(Country.fromName('united_states'), Country.unitedStates);
      expect(
        Country.fromName('Bosnia and Herzegovina'),
        Country.bosniaAndHerzegovina,
      );
      expect(Country.fromName('côte d\'ivoire'), Country.coteDivoire);
    });

    test('finds common aliases', () {
      expect(Country.fromName('usa'), Country.unitedStates);
      expect(Country.fromName('America'), Country.unitedStates);
      expect(Country.fromName('uk'), Country.unitedKingdom);
      expect(Country.fromName('Britain'), Country.unitedKingdom);
      expect(Country.fromName('uae'), Country.unitedArabEmirates);
      expect(Country.fromName('czechia'), Country.czechRepublic);
      expect(Country.fromName('holland'), Country.netherlands);
      expect(Country.fromName('burma'), Country.myanmar);
      expect(Country.fromName('swaziland'), Country.eswatini);
      expect(Country.fromName('ivory coast'), Country.coteDivoire);
      expect(Country.fromName('east timor'), Country.timorLeste);
      expect(Country.fromName('vatican'), Country.vaticanCity);
      expect(Country.fromName('macau'), Country.macao);
      expect(Country.fromName('turkiye'), Country.turkey);
      expect(Country.fromName('korea'), Country.southKorea);
      expect(Country.fromName('dprk'), Country.northKorea);
      expect(Country.fromName('dr congo'), Country.congoKinshasa);
      expect(
        Country.fromName('democratic republic of the congo'),
        Country.congoKinshasa,
      );
    });

    test('returns null for unknown or blank input', () {
      expect(Country.fromName(''), isNull);
      expect(Country.fromName('   '), isNull);
      expect(Country.fromName('atlantis'), isNull);
      expect(Country.fromName('not a country'), isNull);
    });
  });

  group('Country.fromAny', () {
    test('resolves enum, codes, names and aliases', () {
      expect(Country.fromAny(Country.japan), Country.japan);
      expect(Country.fromAny('jp'), Country.japan);
      expect(Country.fromAny('JPN'), Country.japan);
      expect(Country.fromAny('Japan'), Country.japan);
      expect(Country.fromAny('usa'), Country.unitedStates);
      expect(Country.fromAny('GB-ENG'), Country.england);
    });

    test('returns null for unsupported input', () {
      expect(Country.fromAny(null), isNull);
      expect(Country.fromAny(42), isNull);
      expect(Country.fromAny(''), isNull);
      expect(Country.fromAny('nope'), isNull);
    });
  });

  group('Country.search', () {
    test('returns exact matches first', () {
      expect(Country.search('iran').first, Country.iran);
      expect(Country.search('IR').first, Country.iran);
      expect(Country.search('IRN').first, Country.iran);
      expect(Country.search('usa').first, Country.unitedStates);
      expect(Country.search('deu').first, Country.germany);
      expect(Country.search('united states').first, Country.unitedStates);
    });

    test('supports prefix and substring matching', () {
      final prefixResults = Country.search('ger');
      expect(prefixResults.first, Country.germany);
      expect(prefixResults, [
        Country.germany,
        Country.algeria,
        Country.niger,
        Country.nigeria,
      ]);

      final containsResults = Country.search('land');
      expect(containsResults, contains(Country.poland));
      expect(containsResults, contains(Country.finland));
      expect(containsResults, contains(Country.iceland));
    });

    test('is case-insensitive and trims input', () {
      expect(Country.search('  GeRmAnY  ').first, Country.germany);
    });

    test('returns empty list for blank or unknown queries', () {
      expect(Country.search(''), isEmpty);
      expect(Country.search('   '), isEmpty);
      expect(Country.search('zzzzzz'), isEmpty);
    });

    test('matches aliases', () {
      expect(Country.search('uk'), contains(Country.unitedKingdom));
      expect(Country.search('holland'), contains(Country.netherlands));
      expect(Country.search('czechia'), contains(Country.czechRepublic));
    });
  });

  group('normalizeCountryName', () {
    test('normalizes casing, spacing and punctuation', () {
      expect(normalizeCountryName('  United States! '), 'united-states');
      expect(normalizeCountryName('United_States'), 'united-states');
      expect(normalizeCountryName('Trinidad & Tobago'), 'trinidad-and-tobago');
      expect(normalizeCountryName('---Iran---'), 'iran');
      expect(normalizeCountryName(''), '');
    });
  });

  group('Country collections', () {
    test('allCodes and allNames are complete and unique', () {
      expect(Country.allCodes.toSet().length, 256);
      expect(Country.allNames.toSet().length, 256);
      expect(Country.allDisplayNames.toSet().length, 256);
      expect(Country.allCodes, contains('IR'));
      expect(Country.allCodes, contains('GB-ENG'));
      expect(Country.allNames, contains('united-states'));
    });
  });
}

import 'package:flutter/widgets.dart';

import '../data/country_data.dart';
import '../enums/country_enum.dart';

/// Legacy map from country name to country code.
const Map<String, String> countryMappings = countryNameToCode;

/// Legacy map from country code to country name.
const Map<String, String> countryMapping = countryCodeToName;

/// Utility helpers for looking up and converting country information.
class CountryFlags {
  CountryFlags._();

  /// Asset directory that contains the flag PNG files.
  static const String assetDirectory = 'assets';

  /// Package name used to resolve flag assets.
  static const String defaultPackage = 'flutter_country_flags';

  /// Resolve any supported input to a [Country] enum value.
  ///
  /// Accepts a [Country], an ISO alpha-2 code, an ISO alpha-3 code,
  /// a special region code or a country name / alias.
  static Country? resolve(Object? input) {
    if (input == null) return null;
    if (input is Country) return input;
    if (input is String) {
      if (input.trim().isEmpty) return null;
      return Country.fromCode(input) ?? Country.fromName(input);
    }
    return null;
  }

  /// Get the country code from various input formats.
  ///
  /// Supports ISO alpha-2 codes (`ir`), ISO alpha-3 codes (`irn`),
  /// country names (`iran`, `united states`), aliases (`usa`, `uk`)
  /// and special region codes (`GB-ENG`). Returns null if not found.
  static String? getCountryCode(Object? input) {
    return resolve(input)?.code;
  }

  /// Get the ISO alpha-3 code from various input formats.
  static String? getAlpha3(Object? input) {
    return resolve(input)?.alpha3;
  }

  /// Get the flag emoji from various input formats.
  static String? getEmoji(Object? input) {
    return resolve(input)?.emoji;
  }

  /// Get the raw country name (lowercase, hyphen separated) from a code.
  static String? getCountryName(String code) {
    final country = Country.fromCode(code);
    if (country != null) return country.name;
    return countryMapping[code.trim().toUpperCase()];
  }

  /// Get the formatted display name from any supported input.
  static String? getDisplayName(Object? input) {
    return resolve(input)?.displayName;
  }

  /// Get all available country codes (sorted alphabetically).
  static List<String> getAllCountryCodes() {
    return Country.allCodes.toList()..sort();
  }

  /// Get all available country names (sorted alphabetically).
  static List<String> getAllCountryNames() {
    return Country.allNames.toList()..sort();
  }

  /// Search countries by code, alpha-3, name, display name or alias.
  static List<Country> search(String query) => Country.search(query);

  /// Build the asset path for a flag image.
  ///
  /// Returns `assets/<code>.png` in lower case, or null when the input
  /// cannot be resolved to a country.
  static String? flagAssetPath(Object? input) {
    final country = resolve(input);
    if (country == null) return null;
    return '$assetDirectory/${country.code.toLowerCase()}.png';
  }

  /// Print all available countries (for debugging).
  static void printAllCountries() {
    debugPrint('Available countries:');
    final sorted = Country.allCodes.toList()..sort();
    sorted.forEach(debugPrint);
  }
}

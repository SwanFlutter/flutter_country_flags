## 1.0.0

### Added
- Full support for all **256** flag assets through the `Country` enum, including territories and special regions (Hong Kong, Palestine, Kosovo, Antarctica, and more).
- ISO 3166-1 **alpha-3** support: `Country.alpha3`, `Country.fromAlpha3`, `CountryFlags.getAlpha3`.
- **Flag emoji** support: `Country.emoji`, `CountryFlags.getEmoji`.
- Flexible country resolution: `Country.fromAny` and `CountryFlags.resolve` accept a `Country`, alpha-2 code, alpha-3 code, country name, alias or special region code.
- Country **search**: `Country.search` / `CountryFlags.search` with relevance ordering (exact, prefix, substring).
- Name normalization helper `normalizeCountryName` plus common aliases (`usa`, `uk`, `uae`, `czechia`, `holland`, `burma`, `swaziland`, `ivory coast`, `dr congo`, ...).
- New `CountryFlagGrid` widget for flag galleries and selectors with selection highlight and tap handling.
- New `CountryFlagPicker` widget and `showCountryFlagPicker` modal bottom sheet with live search.
- New `FlutterCountryFlags` options: `border`, `boxShadow`, `semanticLabel`, `countryNameMaxLines` and `countryNameOverflow`.
- New `CountryFlags.flagAssetPath` helper.
- Comprehensive test suite (80 tests) covering data integrity, enum lookups, utility methods and widgets.
- Example app updated with picker, flag grid, borders/shadows and new lookup APIs.

### Fixed
- Fixed ISO alpha-3 lookups in `CountryFlags.getCountryCode` (previously never matched).
- Fixed incomplete `countryMapping` (70 codes such as `CN`, `KR`, `BS` were missing) so `getCountryName` and `getAllCountryCodes` now cover all flags.
- Removed unsafe partial matching in `getCountryCode` that could resolve invalid input to the wrong country.
- Fixed `Country.displayName` formatting for minor words (`and`, `of`, `the`) and `Côte d'Ivoire`.
- Fixed example imports for Flutter 3.50 (`material_ui`) and replaced outdated placeholder tests.

### Changed
- `FlutterCountryFlags` now resolves all input formats through the unified `Country` data.
- Requires Dart `>=3.14.0` and Flutter `>=3.50.0`.
- Regenerated `countryMapping` / `countryMappings` to stay consistent with the `Country` enum.

## 0.0.1

- Initial release
- Support for 240+ country flags
- Multiple input format support
- Customizable styling options
- Multiple widget variants
- Comprehensive error handling

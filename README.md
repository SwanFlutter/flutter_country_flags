# Flutter Country Flags 🏳️

A comprehensive Flutter package for displaying country flags with support for multiple input formats, search, pickers and customizable styling options.

## Features ✨

- 🌍 **256 Country Flags**: Complete collection of world country flags and territories
- 🔤 **Multiple Input Formats**: ISO alpha-2 codes, ISO alpha-3 codes, country names, aliases and special region codes
- 🔎 **Search & Lookup**: Search countries by name, code, alpha-3 or alias; resolve any input to a `Country`
- 🎯 **Country Picker**: Ready-to-use searchable `CountryFlagPicker` and `showCountryFlagPicker` bottom sheet
- 🧱 **Flag Grid**: `CountryFlagGrid` for flag galleries and selectors with selection and tap handling
- 🎨 **Customizable Styling**: Sizes, shapes, border radius, borders, shadows and text styles
- 😀 **Flag Emoji**: Convert countries to Unicode flag emoji
- ♿ **Accessibility**: Semantic labels on flags
- 🔄 **Smart Fallback**: Graceful error handling with customizable fallback display
- 📱 **Multiple Widgets**: Different widgets for different use cases

![Capture41](https://github.com/user-attachments/assets/41540a42-38fe-4091-a797-56d4c4f43db7)

## Requirements

- Dart `>=3.14.0`
- Flutter `>=3.50.0`

## Installation 📦

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  flutter_country_flags: ^1.0.0
```

Then run:

```bash
flutter pub get
```

## Usage 🚀

### Basic Usage

```dart
import 'package:flutter_country_flags/flutter_country_flags.dart';

// Basic flag display
FlutterCountryFlags(
  country: 'ir', // Iran flag
  width: 60,
  height: 40,
)
```

### Different Input Formats

```dart
// Using Country enum (Type-safe, recommended)
FlutterCountryFlags(country: Country.iran)

// ISO alpha-2 code
FlutterCountryFlags(country: 'ir')

// ISO alpha-3 code
FlutterCountryFlags(country: 'irn')

// Country name
FlutterCountryFlags(country: 'iran')

// Country name with spaces / aliases
FlutterCountryFlags(country: 'united states')
FlutterCountryFlags(country: 'usa')
FlutterCountryFlags(country: 'uk')

// Special region code
FlutterCountryFlags(country: 'GB-ENG')
```

### Widget Variants

#### 1. Standard Flag Widget
```dart
FlutterCountryFlags(
  country: Country.unitedStates, // Type-safe enum
  width: 60,
  height: 40,
  fit: BoxFit.cover,
  borderRadius: 8.0,
  border: Border.all(color: Colors.black12),
  boxShadow: const [
    BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
  ],
)
```

#### 2. Simple Country Flag
```dart
CountryFlag(
  country: Country.unitedKingdom,
  size: 24, // Creates 24x16.8 flag (standard ratio)
)
```

#### 3. Circular Flag
```dart
CircularCountryFlag(
  country: Country.germany,
  size: 50,
)
```

#### 4. Flag with Country Name
```dart
CountryFlagWithName(
  country: Country.france,
  flagWidth: 50,
  flagHeight: 35,
  textStyle: TextStyle(fontSize: 12),
)
```

#### 5. Country Flag Grid
```dart
CountryFlagGrid(
  countries: [Country.iran, Country.germany, Country.japan],
  crossAxisCount: 4,
  selected: Country.iran,
  onTap: (country) {
    setState(() => selected = country);
  },
)
```

#### 6. Country Picker (Modal Bottom Sheet)
```dart
final Country? selected = await showCountryFlagPicker(
  context,
  initialCountry: Country.iran,
  title: 'Select Country',
);

if (selected != null) {
  print(selected.displayName); // e.g. Germany
}
```

#### 7. Embedded Country Picker
```dart
CountryFlagPicker(
  initialCountry: Country.iran,
  countries: [Country.iran, Country.germany, Country.japan], // optional subset
  onSelected: (country) {
    print(country.name);
  },
)
```

### Advanced Customization

```dart
FlutterCountryFlags(
  country: Country.japan, // Type-safe enum
  width: 80,
  height: 60,
  fit: BoxFit.cover,
  isCircular: true,
  borderRadius: 12.0,
  showCountryName: true,
  countryNameMaxLines: 1,
  countryNameOverflow: TextOverflow.ellipsis,
  countryNameStyle: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: Colors.blue,
  ),
  border: Border.all(color: Colors.blue, width: 2),
  boxShadow: const [
    BoxShadow(color: Colors.black26, blurRadius: 6),
  ],
  semanticLabel: 'Japan flag',
  fallbackText: 'No Flag',
)
```

## Supported Countries 🌎

The package supports all 256 flag assets including:

- All UN member states
- Dependent territories
- Special regions (e.g., England, Scotland, Wales, Northern Ireland)
- Other flags (e.g., European Union, Kosovo, Antarctica)

### Popular Country Codes

#### Using Type-Safe Enum (Recommended)
```dart
Country.iran          // 🇮🇷 Iran
Country.unitedStates  // 🇺🇸 United States
Country.unitedKingdom // 🇬🇧 United Kingdom
Country.germany       // 🇩🇪 Germany
Country.france        // 🇫🇷 France
Country.japan         // 🇯🇵 Japan
Country.china         // 🇨🇳 China

// Special regions
Country.england       // 🏴 England
Country.scotland      // 🏴 Scotland
Country.wales         // 🏴 Wales
Country.europeanUnion // 🇪🇺 European Union
```

#### String Formats (Also Supported)
- 🇮🇷 Iran: `'ir'`, `'irn'`, `'iran'`
- 🇺🇸 United States: `'us'`, `'usa'`, `'united states'`, `'america'`
- 🇬🇧 United Kingdom: `'gb'`, `'gbr'`, `'united kingdom'`, `'uk'`
- 🇩🇪 Germany: `'de'`, `'deu'`, `'germany'`
- 🇫🇷 France: `'fr'`, `'fra'`, `'france'`
- 🇯🇵 Japan: `'jp'`, `'jpn'`, `'japan'`
- 🇨🇳 China: `'cn'`, `'chn'`, `'china'`

## API Reference 📚

### FlutterCountryFlags

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `country` | `Country` or `String` | required | Country enum, code or name |
| `width` | `double?` | `50` | Flag width |
| `height` | `double?` | `35` | Flag height |
| `fit` | `BoxFit` | `BoxFit.cover` | How flag fits in bounds |
| `isCircular` | `bool` | `false` | Circular flag shape |
| `borderRadius` | `double` | `4.0` | Corner radius |
| `showCountryName` | `bool` | `false` | Show country name |
| `countryNameStyle` | `TextStyle?` | `null` | Country name styling |
| `countryNameMaxLines` | `int?` | `null` | Max lines for country name |
| `countryNameOverflow` | `TextOverflow?` | `null` | Overflow behavior for name |
| `fallbackText` | `String?` | `null` | Text when flag not found |
| `border` | `BoxBorder?` | `null` | Border around the flag |
| `boxShadow` | `List<BoxShadow>?` | `null` | Shadow behind the flag |
| `semanticLabel` | `String?` | `null` | Accessibility label |
| `package` | `String` | `'flutter_country_flags'` | Package name for assets |

### CountryFlagGrid

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `countries` | `List<Country>` | `const []` | Countries to show (empty = all) |
| `onTap` | `ValueChanged<Country>?` | `null` | Tap callback |
| `selected` | `Country?` | `null` | Highlighted country |
| `crossAxisCount` | `int` | `4` | Number of columns |
| `flagWidth` / `flagHeight` | `double` | `48` / `34` | Flag size |
| `showNames` | `bool` | `true` | Show names under flags |
| `isCircular` | `bool` | `false` | Circular flags |
| `borderRadius` | `double` | `4.0` | Flag corner radius |
| `border` | `BoxBorder?` | `null` | Border around flags |
| `spacing` / `runSpacing` | `double` | `8` / `8` | Grid spacing |
| `nameStyle` | `TextStyle?` | `null` | Style for country names |
| `selectedColor` | `Color?` | theme primary | Highlight color for selected item |
| `padding` | `EdgeInsetsGeometry?` | `EdgeInsets.all(8)` | Padding around the grid |
| `itemHeight` | `double?` | auto | Override item height |
| `package` | `String` | `'flutter_country_flags'` | Package name for assets |

### CountryFlagPicker / showCountryFlagPicker

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `initialCountry` | `Country?` | `null` | Initially selected country |
| `onSelected` | `ValueChanged<Country>?` | `null` | Selection callback (widget only) |
| `title` | `String` | `'Select Country'` | Sheet title |
| `showSearch` | `bool` | `true` | Show search field |
| `searchHintText` | `String` | `'Search country...'` | Search hint |
| `showNames` | `bool` | `true` | Show names under flags |
| `crossAxisCount` | `int` | `4` | Grid columns |
| `flagWidth` / `flagHeight` | `double` | `48` / `34` | Flag size in the grid |
| `countries` | `List<Country>?` | `null` | Optional subset of countries |
| `isCircular` | `bool` | `false` | Circular flags |
| `emptyText` | `String` | `'No countries found'` | Empty search message (widget only) |
| `package` | `String` | `'flutter_country_flags'` | Package name for assets |
| `backgroundColor` | `Color?` | `null` | Sheet background color (`showCountryFlagPicker` only) |
| `isScrollControlled` | `bool` | `true` | Sheet height behavior (`showCountryFlagPicker` only) |

`showCountryFlagPicker` returns `Future<Country?>` — the selected country or `null` if dismissed.

### Other Widgets

| Widget | Parameters | Description |
|--------|------------|-------------|
| `CountryFlag` | `country`, `size` (24), `fit`, `package` | Simple flag with standard 10:7 ratio |
| `CircularCountryFlag` | `country`, `size` (40), `package` | Circular flag |
| `CountryFlagWithName` | `country`, `flagWidth` (60), `flagHeight` (40), `textStyle`, `package` | Flag with display name below |

### Country Enum API

```dart
// Get country from code (alpha-2, alpha-3 or special code)
Country? country = Country.fromCode('IR');    // Country.iran
Country? byAlpha3 = Country.fromCode('IRN');  // Country.iran

// Get country from alpha-3
Country? alpha = Country.fromAlpha3('USA');   // Country.unitedStates

// Get country from name or alias
Country? byName = Country.fromName('iran');   // Country.iran
Country? byAlias = Country.fromName('uk');    // Country.unitedKingdom

// Resolve any input (enum, code, name, alias)
Country? any = Country.fromAny('czechia');    // Country.czechRepublic

// Search countries
List<Country> results = Country.search('ger'); // [Germany, Algeria, Niger, Nigeria]

// Get country properties
Country.iran.code;        // 'IR'
Country.iran.name;        // 'iran'
Country.iran.alpha3;      // 'IRN'
Country.iran.displayName; // 'Iran'
Country.iran.emoji;       // '🇮🇷'

// Get all countries
List<String> codes = Country.allCodes;               // All 256 codes
List<String> names = Country.allNames;               // All internal names
List<String> displayNames = Country.allDisplayNames; // All display names
```

### Utility Methods

```dart
// Resolve any input to a Country
Country? country = CountryFlags.resolve('usa'); // Country.unitedStates

// Get country code from various inputs
String? code = CountryFlags.getCountryCode('iran');  // 'IR'
String? code3 = CountryFlags.getCountryCode('IRN');  // 'IR'
String? codeAlias = CountryFlags.getCountryCode('uk'); // 'GB'

// Get raw country name from code
String? name = CountryFlags.getCountryName('IR');    // 'iran'

// Get formatted display name
String? display = CountryFlags.getDisplayName('us'); // 'United States'

// Get alpha-3 code
String? alpha3 = CountryFlags.getAlpha3('iran');     // 'IRN'

// Get flag emoji
String? emoji = CountryFlags.getEmoji('ir');         // '🇮🇷'

// Get asset path
String? path = CountryFlags.flagAssetPath('ir');     // 'assets/ir.png'

// Search countries
List<Country> matches = CountryFlags.search('iran');

// Get all available country codes / names
List<String> codes = CountryFlags.getAllCountryCodes();
List<String> names = CountryFlags.getAllCountryNames();

// Normalize a free-form name
normalizeCountryName('  United States! '); // 'united-states'
```

## Error Handling 🛡️

The package gracefully handles invalid inputs:

```dart
FlutterCountryFlags(
  country: 'invalid_code',
  fallbackText: 'Unknown',
  // Shows a placeholder with "Unknown" text
)
```

## Examples 💡

Check out the `/example` folder for a comprehensive demo showing:
- Different input formats (enum, alpha-2, alpha-3, names, aliases)
- Searchable country picker and flag grid
- Borders, shadows and custom styling
- Error handling

## Testing 🧪

Run the test suite from the package root:

```bash
flutter test
```

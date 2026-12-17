import 'package:material_ui/material_ui.dart';

import 'arc/enums/country_enum.dart';
import 'arc/tools/country_flags.dart';

export 'arc/data/country_data.dart';
export 'arc/enums/country_enum.dart';
export 'arc/tools/country_flags.dart';

/// Main widget for displaying country flags.
///
/// The [country] can be a [Country] enum value, an ISO alpha-2 code
/// (e.g. `'IR'`), an ISO alpha-3 code (e.g. `'IRN'`) or a country name
/// (e.g. `'iran'`, `'United States'`).
class FlutterCountryFlags extends StatelessWidget {
  /// Country enum or code (ISO 2-letter, 3-letter, or country name)
  final dynamic country;

  /// Width of the flag
  final double? width;

  /// Height of the flag
  final double? height;

  /// How the flag should fit within its bounds
  final BoxFit fit;

  /// Whether to display the flag in circular shape
  final bool isCircular;

  /// Border radius for rounded corners (ignored if isCircular is true)
  final double borderRadius;

  /// Text to show when flag is not found
  final String? fallbackText;

  /// Whether to show country name below the flag
  final bool showCountryName;

  /// Style for country name text
  final TextStyle? countryNameStyle;

  /// Maximum number of lines for the country name (null means unlimited)
  final int? countryNameMaxLines;

  /// How to handle overflowing country name text
  final TextOverflow? countryNameOverflow;

  /// Package name for assets (usually 'flutter_country_flags')
  final String package;

  /// Optional border drawn around the flag
  final BoxBorder? border;

  /// Optional shadow painted behind the flag
  final List<BoxShadow>? boxShadow;

  /// Optional accessibility label for the flag image
  final String? semanticLabel;

  const FlutterCountryFlags({
    super.key,
    required this.country,
    this.width = 50,
    this.height = 35,
    this.fit = BoxFit.cover,
    this.isCircular = false,
    this.borderRadius = 4.0,
    this.fallbackText,
    this.showCountryName = false,
    this.countryNameStyle,
    this.countryNameMaxLines,
    this.countryNameOverflow,
    this.package = CountryFlags.defaultPackage,
    this.border,
    this.boxShadow,
    this.semanticLabel,
  });

  /// Effective border radius for the flag shape.
  BorderRadius get _effectiveBorderRadius {
    return BorderRadius.circular(isCircular ? (width ?? 50) / 2 : borderRadius);
  }

  @override
  Widget build(BuildContext context) {
    final resolved = CountryFlags.resolve(country);
    final radius = _effectiveBorderRadius;

    Widget flagWidget;
    if (resolved == null) {
      flagWidget = _buildFallback(radius);
    } else {
      flagWidget = _decorate(
        ClipRRect(
          borderRadius: radius,
          child: Image.asset(
            'assets/${resolved.code.toLowerCase()}.png',
            package: package,
            width: width,
            height: height,
            fit: fit,
            semanticLabel: semanticLabel ?? resolved.displayName,
            errorBuilder: (context, error, stackTrace) =>
                _buildFallback(radius),
          ),
        ),
        radius,
      );
    }

    if (showCountryName) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          flagWidget,
          const SizedBox(height: 4),
          Text(
            resolved?.displayName ?? _getFallbackText(),
            style:
                countryNameStyle ??
                const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
            maxLines: countryNameMaxLines,
            overflow:
                countryNameOverflow ??
                (countryNameMaxLines != null ? TextOverflow.ellipsis : null),
          ),
        ],
      );
    }

    return flagWidget;
  }

  /// Wrap [child] with optional border and shadow.
  Widget _decorate(Widget child, BorderRadius radius, {Border? defaultBorder}) {
    final effectiveBorder = border ?? defaultBorder;
    if (effectiveBorder == null && boxShadow == null) {
      return child;
    }
    return Container(
      decoration: BoxDecoration(borderRadius: radius, boxShadow: boxShadow),
      foregroundDecoration: effectiveBorder == null
          ? null
          : BoxDecoration(borderRadius: radius, border: effectiveBorder),
      child: child,
    );
  }

  Widget _buildFallback(BorderRadius radius) {
    final placeholder = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: Colors.grey[300], borderRadius: radius),
      child: Center(
        child: Text(
          fallbackText ?? _getFallbackText(),
          style: TextStyle(
            fontSize: (width ?? 50) * 0.2,
            fontWeight: FontWeight.bold,
            color: Colors.grey[600],
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
    return _decorate(
      placeholder,
      radius,
      defaultBorder: Border.all(color: Colors.grey[400]!),
    );
  }

  /// Get fallback text for display
  String _getFallbackText() {
    if (country is Country) {
      return (country as Country).code;
    } else if (country is String) {
      final text = (country as String).trim();
      return text.isEmpty ? 'N/A' : text.toUpperCase();
    }
    return 'N/A';
  }
}

/// Simple flag widget without extra features
class CountryFlag extends StatelessWidget {
  final dynamic country;
  final double size;
  final BoxFit fit;
  final String package;

  const CountryFlag({
    super.key,
    required this.country,
    this.size = 24,
    this.fit = BoxFit.cover,
    this.package = CountryFlags.defaultPackage,
  });

  @override
  Widget build(BuildContext context) {
    return FlutterCountryFlags(
      country: country,
      width: size,
      height: size * 0.7, // Standard flag ratio
      fit: fit,
      package: package,
    );
  }
}

/// Circular flag widget
class CircularCountryFlag extends StatelessWidget {
  final dynamic country;
  final double size;
  final String package;

  const CircularCountryFlag({
    super.key,
    required this.country,
    this.size = 40,
    this.package = CountryFlags.defaultPackage,
  });

  @override
  Widget build(BuildContext context) {
    return FlutterCountryFlags(
      country: country,
      width: size,
      height: size,
      isCircular: true,
      fit: BoxFit.cover,
      package: package,
    );
  }
}

/// Flag with country name
class CountryFlagWithName extends StatelessWidget {
  final dynamic country;
  final double flagWidth;
  final double flagHeight;
  final TextStyle? textStyle;
  final String package;

  const CountryFlagWithName({
    super.key,
    required this.country,
    this.flagWidth = 60,
    this.flagHeight = 40,
    this.textStyle,
    this.package = CountryFlags.defaultPackage,
  });

  @override
  Widget build(BuildContext context) {
    return FlutterCountryFlags(
      country: country,
      width: flagWidth,
      height: flagHeight,
      showCountryName: true,
      countryNameStyle: textStyle,
      package: package,
    );
  }
}

/// A scrollable grid of country flags.
///
/// Useful for building country selectors, dashboards or flag galleries.
/// Provide [onTap] to make items tappable and [selected] to highlight the
/// currently selected country.
class CountryFlagGrid extends StatelessWidget {
  /// Countries to display. Defaults to all supported countries.
  final List<Country> countries;

  /// Called when a flag is tapped.
  final ValueChanged<Country>? onTap;

  /// Currently selected country, highlighted when set.
  final Country? selected;

  /// Number of columns in the grid.
  final int crossAxisCount;

  /// Width of each flag.
  final double flagWidth;

  /// Height of each flag.
  final double flagHeight;

  /// Horizontal spacing between grid items.
  final double spacing;

  /// Vertical spacing between grid rows.
  final double runSpacing;

  /// Whether to show the country name under each flag.
  final bool showNames;

  /// Style for the country names.
  final TextStyle? nameStyle;

  /// Whether flags are rendered as circles.
  final bool isCircular;

  /// Border radius of each flag.
  final double borderRadius;

  /// Optional border drawn around each flag.
  final BoxBorder? border;

  /// Background color of the selected item.
  final Color? selectedColor;

  /// Padding around the grid.
  final EdgeInsetsGeometry? padding;

  /// Package name for assets.
  final String package;

  /// Optional scroll controller.
  final ScrollController? controller;

  /// Height of each grid item. Computed automatically when null.
  final double? itemHeight;

  const CountryFlagGrid({
    super.key,
    this.countries = const [],
    this.onTap,
    this.selected,
    this.crossAxisCount = 4,
    this.flagWidth = 48,
    this.flagHeight = 34,
    this.spacing = 8,
    this.runSpacing = 8,
    this.showNames = true,
    this.nameStyle,
    this.isCircular = false,
    this.borderRadius = 4.0,
    this.border,
    this.selectedColor,
    this.padding = const EdgeInsets.all(8),
    this.package = CountryFlags.defaultPackage,
    this.controller,
    this.itemHeight,
  });

  double get _effectiveItemHeight {
    return itemHeight ?? (flagHeight + (showNames ? 28 : 0) + 8);
  }

  @override
  Widget build(BuildContext context) {
    final items = countries.isEmpty ? Country.values : countries;
    final grid = GridView.builder(
      controller: controller,
      padding: padding,
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: runSpacing,
        crossAxisSpacing: spacing,
        mainAxisExtent: _effectiveItemHeight,
      ),
      itemBuilder: (context, index) => _buildItem(context, items[index]),
    );
    if (onTap == null) return grid;
    return Material(type: MaterialType.transparency, child: grid);
  }

  Widget _buildItem(BuildContext context, Country country) {
    final isSelected = selected == country;
    final highlightColor =
        selectedColor ?? Theme.of(context).colorScheme.primary;

    Widget item = FlutterCountryFlags(
      country: country,
      width: flagWidth,
      height: flagHeight,
      isCircular: isCircular,
      borderRadius: borderRadius,
      border: border,
      showCountryName: showNames,
      countryNameStyle: nameStyle,
      countryNameMaxLines: showNames ? 1 : null,
      countryNameOverflow: showNames ? TextOverflow.ellipsis : null,
      package: package,
      semanticLabel: country.displayName,
    );

    item = Padding(
      padding: const EdgeInsets.all(4),
      child: Center(child: item),
    );

    if (isSelected) {
      item = Container(
        decoration: BoxDecoration(
          color: highlightColor.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(8),
        ),
        child: item,
      );
    }

    if (onTap != null) {
      item = InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => onTap!(country),
        child: item,
      );
    }

    return Semantics(
      button: onTap != null,
      selected: isSelected,
      label: country.displayName,
      child: item,
    );
  }
}

/// A searchable, scrollable country picker with flag previews.
///
/// Can be embedded anywhere in your UI or shown as a modal bottom sheet
/// using [showCountryFlagPicker].
class CountryFlagPicker extends StatefulWidget {
  /// Called when the user selects a country.
  final ValueChanged<Country>? onSelected;

  /// Country highlighted as currently selected.
  final Country? initialCountry;

  /// Title shown at the top of the picker.
  final String title;

  /// Hint text of the search field.
  final String searchHintText;

  /// Whether to show the search field.
  final bool showSearch;

  /// Whether to show country names under the flags.
  final bool showNames;

  /// Number of grid columns.
  final int crossAxisCount;

  /// Width of each flag in the grid.
  final double flagWidth;

  /// Height of each flag in the grid.
  final double flagHeight;

  /// Whether flags are rendered as circles.
  final bool isCircular;

  /// Package name for assets.
  final String package;

  /// Optional subset of countries to display. Defaults to all countries.
  final List<Country>? countries;

  /// Message shown when no country matches the search query.
  final String emptyText;

  const CountryFlagPicker({
    super.key,
    this.onSelected,
    this.initialCountry,
    this.title = 'Select Country',
    this.searchHintText = 'Search country...',
    this.showSearch = true,
    this.showNames = true,
    this.crossAxisCount = 4,
    this.flagWidth = 48,
    this.flagHeight = 34,
    this.isCircular = false,
    this.package = CountryFlags.defaultPackage,
    this.countries,
    this.emptyText = 'No countries found',
  });

  @override
  State<CountryFlagPicker> createState() => _CountryFlagPickerState();
}

class _CountryFlagPickerState extends State<CountryFlagPicker> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Country> get _filteredCountries {
    final source = widget.countries ?? Country.values;
    final trimmed = _query.trim();
    if (trimmed.isEmpty) {
      final list = source.toList();
      list.sort((a, b) => a.displayName.compareTo(b.displayName));
      return list;
    }
    final results = Country.search(trimmed);
    final allowed = source.toSet();
    return results.where(allowed.contains).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mediaQuery = MediaQuery.of(context);
    final availableHeight =
        mediaQuery.size.height - mediaQuery.viewInsets.bottom;
    final countries = _filteredCountries;

    return SafeArea(
      child: SizedBox(
        height: availableHeight * 0.8,
        child: Column(
          children: [
            const SizedBox(height: 8),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurfaceVariant.withValues(
                  alpha: 0.4,
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            if (widget.title.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Text(
                  widget.title,
                  style: theme.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
              ),
            if (widget.showSearch)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: widget.searchHintText,
                    prefixIcon: const Icon(Icons.search),
                    border: const OutlineInputBorder(),
                    isDense: true,
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          ),
                  ),
                ),
              ),
            Expanded(
              child: countries.isEmpty
                  ? Center(
                      child: Text(
                        widget.emptyText,
                        style: theme.textTheme.bodyMedium,
                      ),
                    )
                  : CountryFlagGrid(
                      countries: countries,
                      selected: widget.initialCountry,
                      onTap: widget.onSelected,
                      crossAxisCount: widget.crossAxisCount,
                      flagWidth: widget.flagWidth,
                      flagHeight: widget.flagHeight,
                      showNames: widget.showNames,
                      isCircular: widget.isCircular,
                      package: widget.package,
                      padding: const EdgeInsets.all(12),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Show a searchable country picker as a modal bottom sheet.
///
/// Returns the selected [Country], or null if the sheet was dismissed.
Future<Country?> showCountryFlagPicker(
  BuildContext context, {
  Country? initialCountry,
  String title = 'Select Country',
  String searchHintText = 'Search country...',
  bool showSearch = true,
  bool showNames = true,
  int crossAxisCount = 4,
  double flagWidth = 48,
  double flagHeight = 34,
  bool isCircular = false,
  String package = CountryFlags.defaultPackage,
  List<Country>? countries,
  Color? backgroundColor,
  bool isScrollControlled = true,
}) {
  return showModalBottomSheet<Country>(
    context: context,
    isScrollControlled: isScrollControlled,
    backgroundColor: backgroundColor,
    builder: (sheetContext) {
      final viewInsets = MediaQuery.viewInsetsOf(sheetContext);
      return Padding(
        padding: EdgeInsets.only(bottom: viewInsets.bottom),
        child: CountryFlagPicker(
          initialCountry: initialCountry,
          title: title,
          searchHintText: searchHintText,
          showSearch: showSearch,
          showNames: showNames,
          crossAxisCount: crossAxisCount,
          flagWidth: flagWidth,
          flagHeight: flagHeight,
          isCircular: isCircular,
          package: package,
          countries: countries,
          onSelected: (country) => Navigator.of(sheetContext).pop(country),
        ),
      );
    },
  );
}

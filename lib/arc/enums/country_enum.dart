import '../data/country_data.dart';

/// Enum for all supported countries with their ISO codes.
enum Country {
  // A
  afghanistan('AF', 'afghanistan'),
  alandIslands('AX', 'aland-islands'),
  albania('AL', 'albania'),
  algeria('DZ', 'algeria'),
  americanSamoa('AS', 'american-samoa'),
  andorra('AD', 'andorra'),
  angola('AO', 'angola'),
  anguilla('AI', 'anguilla'),
  antarctica('AQ', 'antarctica'),
  antiguaAndBarbuda('AG', 'antigua-and-barbuda'),
  argentina('AR', 'argentina'),
  armenia('AM', 'armenia'),
  aruba('AW', 'aruba'),
  australia('AU', 'australia'),
  austria('AT', 'austria'),
  azerbaijan('AZ', 'azerbaijan'),

  // B
  bahamas('BS', 'bahamas'),
  bahrain('BH', 'bahrain'),
  bangladesh('BD', 'bangladesh'),
  barbados('BB', 'barbados'),
  belarus('BY', 'belarus'),
  belgium('BE', 'belgium'),
  belize('BZ', 'belize'),
  benin('BJ', 'benin'),
  bermuda('BM', 'bermuda'),
  bhutan('BT', 'bhutan'),
  bolivia('BO', 'bolivia'),
  bonaireSintEustatiusAndSaba('BQ', 'bonaire-sint-eustatius-and-saba'),
  bosniaAndHerzegovina('BA', 'bosnia-and-herzegovina'),
  botswana('BW', 'botswana'),
  bouvetIsland('BV', 'bouvet-island'),
  brazil('BR', 'brazil'),
  britishIndianOceanTerritory('IO', 'british-indian-ocean-territory'),
  britishVirginIslands('VG', 'british-virgin-islands'),
  brunei('BN', 'brunei'),
  bulgaria('BG', 'bulgaria'),
  burkinaFaso('BF', 'burkina-faso'),
  burundi('BI', 'burundi'),

  // C
  cambodia('KH', 'cambodia'),
  cameroon('CM', 'cameroon'),
  canada('CA', 'canada'),
  capeVerde('CV', 'cape-verde'),
  caymanIslands('KY', 'cayman-islands'),
  centralAfricanRepublic('CF', 'central-african-republic'),
  chad('TD', 'chad'),
  chile('CL', 'chile'),
  china('CN', 'china'),
  christmasIsland('CX', 'christmas-island'),
  cocosIslands('CC', 'cocos-islands'),
  colombia('CO', 'colombia'),
  comoros('KM', 'comoros'),
  congoBrazzaville('CG', 'congo-brazzaville'),
  congoKinshasa('CD', 'congo-kinshasa'),
  cookIslands('CK', 'cook-islands'),
  costaRica('CR', 'costa-rica'),
  coteDivoire('CI', 'cote-divoire'),
  croatia('HR', 'croatia'),
  cuba('CU', 'cuba'),
  curacao('CW', 'curacao'),
  cyprus('CY', 'cyprus'),
  czechRepublic('CZ', 'czech-republic'),

  // D
  denmark('DK', 'denmark'),
  djibouti('DJ', 'djibouti'),
  dominica('DM', 'dominica'),
  dominicanRepublic('DO', 'dominican-republic'),

  // E
  ecuador('EC', 'ecuador'),
  egypt('EG', 'egypt'),
  elSalvador('SV', 'el-salvador'),
  equatorialGuinea('GQ', 'equatorial-guinea'),
  eritrea('ER', 'eritrea'),
  estonia('EE', 'estonia'),
  eswatini('SZ', 'eswatini'),
  ethiopia('ET', 'ethiopia'),

  // F
  falklandIslands('FK', 'falkland-islands'),
  faroeIslands('FO', 'faroe-islands'),
  fiji('FJ', 'fiji'),
  finland('FI', 'finland'),
  france('FR', 'france'),
  frenchGuiana('GF', 'french-guiana'),
  frenchPolynesia('PF', 'french-polynesia'),
  frenchSouthernTerritories('TF', 'french-southern-territories'),

  // G
  gabon('GA', 'gabon'),
  gambia('GM', 'gambia'),
  georgia('GE', 'georgia'),
  germany('DE', 'germany'),
  ghana('GH', 'ghana'),
  gibraltar('GI', 'gibraltar'),
  greece('GR', 'greece'),
  greenland('GL', 'greenland'),
  grenada('GD', 'grenada'),
  guadeloupe('GP', 'guadeloupe'),
  guam('GU', 'guam'),
  guatemala('GT', 'guatemala'),
  guernsey('GG', 'guernsey'),
  guinea('GN', 'guinea'),
  guineaBissau('GW', 'guinea-bissau'),
  guyana('GY', 'guyana'),

  // H
  haiti('HT', 'haiti'),
  heardIslandAndMcdonaldIslands('HM', 'heard-island-and-mcdonald-islands'),
  honduras('HN', 'honduras'),
  hongKong('HK', 'hong-kong'),
  hungary('HU', 'hungary'),

  // I
  iceland('IS', 'iceland'),
  india('IN', 'india'),
  indonesia('ID', 'indonesia'),
  iran('IR', 'iran'),
  iraq('IQ', 'iraq'),
  ireland('IE', 'ireland'),
  isleOfMan('IM', 'isle-of-man'),
  israel('IL', 'israel'),
  italy('IT', 'italy'),

  // J
  jamaica('JM', 'jamaica'),
  japan('JP', 'japan'),
  jersey('JE', 'jersey'),
  jordan('JO', 'jordan'),

  // K
  kazakhstan('KZ', 'kazakhstan'),
  kenya('KE', 'kenya'),
  kiribati('KI', 'kiribati'),
  kosovo('XK', 'kosovo'),
  kuwait('KW', 'kuwait'),
  kyrgyzstan('KG', 'kyrgyzstan'),

  // L
  laos('LA', 'laos'),
  latvia('LV', 'latvia'),
  lebanon('LB', 'lebanon'),
  lesotho('LS', 'lesotho'),
  liberia('LR', 'liberia'),
  libya('LY', 'libya'),
  liechtenstein('LI', 'liechtenstein'),
  lithuania('LT', 'lithuania'),
  luxembourg('LU', 'luxembourg'),

  // M
  macao('MO', 'macao'),
  madagascar('MG', 'madagascar'),
  malawi('MW', 'malawi'),
  malaysia('MY', 'malaysia'),
  maldives('MV', 'maldives'),
  mali('ML', 'mali'),
  malta('MT', 'malta'),
  marshallIslands('MH', 'marshall-islands'),
  martinique('MQ', 'martinique'),
  mauritania('MR', 'mauritania'),
  mauritius('MU', 'mauritius'),
  mayotte('YT', 'mayotte'),
  mexico('MX', 'mexico'),
  micronesia('FM', 'micronesia'),
  moldova('MD', 'moldova'),
  monaco('MC', 'monaco'),
  mongolia('MN', 'mongolia'),
  montenegro('ME', 'montenegro'),
  montserrat('MS', 'montserrat'),
  morocco('MA', 'morocco'),
  mozambique('MZ', 'mozambique'),
  myanmar('MM', 'myanmar'),

  // N
  namibia('NA', 'namibia'),
  nauru('NR', 'nauru'),
  nepal('NP', 'nepal'),
  netherlands('NL', 'netherlands'),
  netherlandsAntilles('AN', 'netherlands-antilles'),
  newCaledonia('NC', 'new-caledonia'),
  newZealand('NZ', 'new-zealand'),
  nicaragua('NI', 'nicaragua'),
  niger('NE', 'niger'),
  nigeria('NG', 'nigeria'),
  niue('NU', 'niue'),
  norfolkIsland('NF', 'norfolk-island'),
  northKorea('KP', 'north-korea'),
  northMacedonia('MK', 'north-macedonia'),
  northernMarianaIslands('MP', 'northern-mariana-islands'),
  norway('NO', 'norway'),

  // O
  oman('OM', 'oman'),

  // P
  pakistan('PK', 'pakistan'),
  palau('PW', 'palau'),
  palestine('PS', 'palestine'),
  panama('PA', 'panama'),
  papuaNewGuinea('PG', 'papua-new-guinea'),
  paraguay('PY', 'paraguay'),
  peru('PE', 'peru'),
  philippines('PH', 'philippines'),
  pitcairn('PN', 'pitcairn'),
  poland('PL', 'poland'),
  portugal('PT', 'portugal'),
  puertoRico('PR', 'puerto-rico'),

  // Q
  qatar('QA', 'qatar'),

  // R
  reunion('RE', 'reunion'),
  romania('RO', 'romania'),
  russia('RU', 'russia'),
  rwanda('RW', 'rwanda'),

  // S
  saintBarthelemy('BL', 'saint-barthelemy'),
  saintHelena('SH', 'saint-helena'),
  saintKittsAndNevis('KN', 'saint-kitts-and-nevis'),
  saintLucia('LC', 'saint-lucia'),
  saintMartin('MF', 'saint-martin'),
  saintPierreAndMiquelon('PM', 'saint-pierre-and-miquelon'),
  saintVincentAndTheGrenadines('VC', 'saint-vincent-and-the-grenadines'),
  samoa('WS', 'samoa'),
  sanMarino('SM', 'san-marino'),
  saoTomeAndPrincipe('ST', 'sao-tome-and-principe'),
  saudiArabia('SA', 'saudi-arabia'),
  senegal('SN', 'senegal'),
  serbia('RS', 'serbia'),
  seychelles('SC', 'seychelles'),
  sierraLeone('SL', 'sierra-leone'),
  singapore('SG', 'singapore'),
  sintMaarten('SX', 'sint-maarten'),
  slovakia('SK', 'slovakia'),
  slovenia('SI', 'slovenia'),
  solomonIslands('SB', 'solomon-islands'),
  somalia('SO', 'somalia'),
  southAfrica('ZA', 'south-africa'),
  southGeorgiaAndTheSouthSandwichIslands(
    'GS',
    'south-georgia-and-the-south-sandwich-islands',
  ),
  southKorea('KR', 'south-korea'),
  southSudan('SS', 'south-sudan'),
  spain('ES', 'spain'),
  sriLanka('LK', 'sri-lanka'),
  sudan('SD', 'sudan'),
  suriname('SR', 'suriname'),
  svalbardAndJanMayen('SJ', 'svalbard-and-jan-mayen'),
  sweden('SE', 'sweden'),
  switzerland('CH', 'switzerland'),
  syria('SY', 'syria'),

  // T
  taiwan('TW', 'taiwan'),
  tajikistan('TJ', 'tajikistan'),
  tanzania('TZ', 'tanzania'),
  thailand('TH', 'thailand'),
  timorLeste('TL', 'timor-leste'),
  togo('TG', 'togo'),
  tokelau('TK', 'tokelau'),
  tonga('TO', 'tonga'),
  trinidadAndTobago('TT', 'trinidad-and-tobago'),
  tunisia('TN', 'tunisia'),
  turkey('TR', 'turkey'),
  turkmenistan('TM', 'turkmenistan'),
  turksAndCaicosIslands('TC', 'turks-and-caicos-islands'),
  tuvalu('TV', 'tuvalu'),

  // U
  uganda('UG', 'uganda'),
  ukraine('UA', 'ukraine'),
  unitedArabEmirates('AE', 'united-arab-emirates'),
  unitedKingdom('GB', 'united-kingdom'),
  unitedStates('US', 'united-states'),
  unitedStatesMinorOutlyingIslands(
    'UM',
    'united-states-minor-outlying-islands',
  ),
  uruguay('UY', 'uruguay'),
  usVirginIslands('VI', 'us-virgin-islands'),
  uzbekistan('UZ', 'uzbekistan'),

  // V
  vanuatu('VU', 'vanuatu'),
  vaticanCity('VA', 'vatican-city'),
  venezuela('VE', 'venezuela'),
  vietnam('VN', 'vietnam'),

  // W
  wallisAndFutuna('WF', 'wallis-and-futuna'),
  westernSahara('EH', 'western-sahara'),

  // Y
  yemen('YE', 'yemen'),

  // Z
  zambia('ZM', 'zambia'),
  zimbabwe('ZW', 'zimbabwe'),

  // Special regions
  europeanUnion('EU', 'european-union'),
  england('GB-ENG', 'england'),
  northernIreland('GB-NIR', 'northern-ireland'),
  scotland('GB-SCT', 'scotland'),
  wales('GB-WLS', 'wales');

  const Country(this.code, this.name);

  /// ISO 3166-1 alpha-2 country code (or special region code like GB-ENG).
  final String code;

  /// Country name (lowercase with dashes).
  final String name;

  /// ISO 3166-1 alpha-3 code, or null for special regions without one.
  String? get alpha3 => countryAlpha3[code];

  /// Unicode flag emoji for this country, or null for special regions
  /// that have no two-letter code.
  String? get emoji {
    if (code.length != 2) return null;
    final upper = code.toUpperCase();
    return String.fromCharCodes(
      upper.codeUnits.map((unit) => 0x1F1E6 + unit - 0x41),
    );
  }

  /// Get display name (formatted for UI).
  String get displayName {
    final override = countryDisplayNameOverrides[code];
    if (override != null) return override;
    const minorWords = {'and', 'of', 'the', 'in', 'on', 'for'};
    final words = name.split('-');
    return words
        .asMap()
        .entries
        .map((entry) {
          final word = entry.value;
          if (word.isEmpty) return word;
          if (entry.key > 0 && minorWords.contains(word)) return word;
          return word[0].toUpperCase() + word.substring(1);
        })
        .join(' ');
  }

  /// Find country by code.
  ///
  /// Accepts ISO alpha-2 codes (e.g. `IR`), ISO alpha-3 codes
  /// (e.g. `IRN`) and special region codes (e.g. `GB-ENG`).
  static Country? fromCode(String code) {
    final clean = code.trim().toLowerCase();
    if (clean.isEmpty) return null;
    for (final country in Country.values) {
      if (country.code.toLowerCase() == clean) return country;
    }
    return fromAlpha3(clean);
  }

  /// Find country by ISO 3166-1 alpha-3 code (e.g. `IRN`).
  static Country? fromAlpha3(String alpha3) {
    final clean = alpha3.trim().toUpperCase();
    if (clean.isEmpty) return null;
    for (final country in Country.values) {
      if (country.alpha3 == clean) return country;
    }
    return null;
  }

  /// Find country by name.
  ///
  /// Accepts canonical names (`united-states`), display names
  /// (`United States`), aliases (`usa`, `uk`, `czechia`) and the
  /// same values with spaces or underscores instead of dashes.
  static Country? fromName(String name) {
    final normalized = normalizeCountryName(name);
    if (normalized.isEmpty) return null;
    for (final country in Country.values) {
      if (country.name == normalized) return country;
    }
    for (final country in Country.values) {
      final aliases = countryAliases[country.code];
      if (aliases != null && aliases.contains(normalized)) return country;
    }
    return null;
  }

  /// Resolve a country from an enum value, a code (alpha-2 / alpha-3 /
  /// special code) or a name / alias.
  static Country? fromAny(Object? input) {
    if (input is Country) return input;
    if (input is String) {
      return fromCode(input) ?? fromName(input);
    }
    return null;
  }

  /// Search countries by code, alpha-3, name, display name or alias.
  ///
  /// Results are ordered by relevance (exact matches first, then prefix
  /// matches, then substring matches) and alphabetically by display name.
  /// Returns an empty list when [query] is blank.
  static List<Country> search(String query) {
    final raw = query.trim().toLowerCase();
    if (raw.isEmpty) return const [];
    final normalized = normalizeCountryName(query);
    final matches = <({Country country, int score})>[];
    for (final country in Country.values) {
      final code = country.code.toLowerCase();
      final alpha3 = country.alpha3?.toLowerCase();
      final display = country.displayName.toLowerCase();
      final aliases = countryAliases[country.code] ?? const <String>[];
      int? score;
      void consider(bool condition, int value) {
        if (condition && (score == null || value < score!)) score = value;
      }

      consider(code == raw || alpha3 == raw, 0);
      consider(country.name == normalized || aliases.contains(normalized), 0);
      consider(display == raw, 0);
      consider(code.startsWith(raw), 1);
      consider(alpha3 != null && alpha3.startsWith(raw), 1);
      consider(country.name.startsWith(normalized), 1);
      consider(display.startsWith(raw), 1);
      consider(aliases.any((a) => a.startsWith(normalized)), 1);
      consider(country.name.contains(normalized), 2);
      consider(display.contains(raw), 2);
      consider(aliases.any((a) => a.contains(normalized)), 2);
      if (score != null) matches.add((country: country, score: score!));
    }
    matches.sort((a, b) {
      final byScore = a.score.compareTo(b.score);
      if (byScore != 0) return byScore;
      return a.country.displayName.compareTo(b.country.displayName);
    });
    return matches.map((m) => m.country).toList();
  }

  /// Get all country codes.
  static List<String> get allCodes =>
      Country.values.map((c) => c.code).toList();

  /// Get all country names.
  static List<String> get allNames =>
      Country.values.map((c) => c.name).toList();

  /// Get all display names.
  static List<String> get allDisplayNames =>
      Country.values.map((c) => c.displayName).toList();
}

/// Normalize a free-form country name to the canonical kebab-case form.
///
/// `'  United States! '` becomes `'united-states'`.
String normalizeCountryName(String input) {
  return input
      .trim()
      .toLowerCase()
      .replaceAll('&', ' and ')
      .replaceAll(RegExp(r"[^a-z0-9À-ÿ]+"), '-')
      .replaceAll(RegExp(r'-+'), '-')
      .replaceAll(RegExp(r'^-|-$'), '');
}

/// Represents a single Tulu script character with metadata
/// for display, tracing, audio, and cross-script equivalents.
class TuluCharacter {
  /// Unicode codepoint for the Tulu-Tigalari character (e.g., 0x11390)
  final int codepoint;

  /// The actual Unicode character string (e.g., '𑎐')
  final String character;

  /// The glyph name from XmlAlieg(mallige) font
  final String glyphName;

  /// English transliteration (e.g., 'KA')
  final String transliteration;

  /// Phonetic pronunciation description
  final String phonetic;

  /// Kannada equivalent character
  final String kannadaEquivalent;

  /// Malayalam equivalent character
  final String malayalamEquivalent;

  /// Category this character belongs to
  final TuluCategory category;

  /// An example word using this character (in Tulu)
  final String? exampleWord;

  /// English meaning of the example word
  final String? exampleMeaning;

  /// Order index within category for progression
  final int orderIndex;

  const TuluCharacter({
    required this.codepoint,
    required this.character,
    required this.glyphName,
    required this.transliteration,
    required this.phonetic,
    required this.kannadaEquivalent,
    required this.malayalamEquivalent,
    required this.category,
    this.exampleWord,
    this.exampleMeaning,
    required this.orderIndex,
  });

  /// Returns the Unicode string representation
  String get unicodeHex => 'U+${codepoint.toRadixString(16).toUpperCase().padLeft(5, '0')}';

  /// Whether this is a supplementary Unicode character (> U+FFFF)
  bool get isSupplementary => codepoint > 0xFFFF;
}

/// Categories of Tulu script characters
enum TuluCategory {
  swara('Swaras (Vowels)', 'ಸ್ವರಗಳು', 'സ്വരങ്ങൾ', '🔴'),
  vyanjana('Vyanjanas (Consonants)', 'ವ್ಯಂಜನಗಳು', 'വ്യഞ്ജനങ്ങൾ', '🟠'),
  gunithakshara('Gunithakshara', 'ಗುಣಿತಾಕ್ಷರ', 'ഗുണിതാക്ഷരങ്ങൾ', '🟢'),
  kootezhuthu('Kootezhuthu (Conjuncts)', 'ಒತ್ತಕ್ಷರ', 'കൂട്ടക്ഷരങ്ങൾ', '🔵'),
  numeral('Numerals', 'ಸಂಖ್ಯೆಗಳು', 'അക്കങ്ങൾ', '🟣');

  final String englishName;
  final String kannadaName;
  final String malayalamName;
  final String emoji;

  const TuluCategory(
    this.englishName,
    this.kannadaName,
    this.malayalamName,
    this.emoji,
  );
}

import '../../models/tulu_character.dart';

/// Complete Tulu-Tigalari script character dataset.
/// Unicode block: U+11380–U+113FF (Tulu-Tigalari)
/// Font: XmlAlieg(mallige)v1.4.ttf
class TuluData {
  TuluData._();

  // ══════════════════════════════════════════════
  //  SWARAS (Vowels) — U+11380 to U+1138F
  // ══════════════════════════════════════════════
  static const List<TuluCharacter> swaras = [
    TuluCharacter(
      codepoint: 0x11380, character: '𑎀', glyphName: 'u11380',
      transliteration: 'A', phonetic: 'a (as in about)',
      kannadaEquivalent: 'ಅ', malayalamEquivalent: 'അ',
      category: TuluCategory.swara, orderIndex: 0,
      exampleWord: 'Amme', exampleMeaning: 'Mother',
    ),
    TuluCharacter(
      codepoint: 0x11381, character: '𑎁', glyphName: 'u11381',
      transliteration: 'AA', phonetic: 'aa (as in father)',
      kannadaEquivalent: 'ಆ', malayalamEquivalent: 'ആ',
      category: TuluCategory.swara, orderIndex: 1,
      exampleWord: 'Aane', exampleMeaning: 'Elephant',
    ),
    TuluCharacter(
      codepoint: 0x11382, character: '𑎂', glyphName: 'u11382',
      transliteration: 'I', phonetic: 'i (as in it)',
      kannadaEquivalent: 'ಇ', malayalamEquivalent: 'ഇ',
      category: TuluCategory.swara, orderIndex: 2,
      exampleWord: 'Iru', exampleMeaning: 'Two',
    ),
    TuluCharacter(
      codepoint: 0x11383, character: '𑎃', glyphName: 'u11383',
      transliteration: 'II', phonetic: 'ee (as in feet)',
      kannadaEquivalent: 'ಈ', malayalamEquivalent: 'ഈ',
      category: TuluCategory.swara, orderIndex: 3,
      exampleWord: 'Eeru', exampleMeaning: 'Fly',
    ),
    TuluCharacter(
      codepoint: 0x11384, character: '𑎄', glyphName: 'u11384',
      transliteration: 'U', phonetic: 'u (as in put)',
      kannadaEquivalent: 'ಉ', malayalamEquivalent: 'ഉ',
      category: TuluCategory.swara, orderIndex: 4,
      exampleWord: 'Uppu', exampleMeaning: 'Salt',
    ),
    TuluCharacter(
      codepoint: 0x11385, character: '𑎅', glyphName: 'u11385',
      transliteration: 'UU', phonetic: 'oo (as in food)',
      kannadaEquivalent: 'ಊ', malayalamEquivalent: 'ഊ',
      category: TuluCategory.swara, orderIndex: 5,
      exampleWord: 'Ooru', exampleMeaning: 'Village',
    ),
    TuluCharacter(
      codepoint: 0x11386, character: '𑎆', glyphName: 'u11386',
      transliteration: 'R', phonetic: 'ri (as in rhythm)',
      kannadaEquivalent: 'ಋ', malayalamEquivalent: 'ഋ',
      category: TuluCategory.swara, orderIndex: 6,
      exampleWord: 'Rishi', exampleMeaning: 'Sage',
    ),
    TuluCharacter(
      codepoint: 0x11387, character: '𑎇', glyphName: 'u11387',
      transliteration: 'RR', phonetic: 'ree (long ri)',
      kannadaEquivalent: 'ೠ', malayalamEquivalent: 'ൠ',
      category: TuluCategory.swara, orderIndex: 7,
    ),
    TuluCharacter(
      codepoint: 0x11388, character: '𑎈', glyphName: 'u11388',
      transliteration: 'L', phonetic: 'lri',
      kannadaEquivalent: 'ಌ', malayalamEquivalent: 'ഌ',
      category: TuluCategory.swara, orderIndex: 8,
    ),
    TuluCharacter(
      codepoint: 0x11389, character: '𑎉', glyphName: 'u11389',
      transliteration: 'LL', phonetic: 'lree',
      kannadaEquivalent: 'ೡ', malayalamEquivalent: 'ൡ',
      category: TuluCategory.swara, orderIndex: 9,
    ),
    TuluCharacter(
      codepoint: 0x1138A, character: '𑎊', glyphName: 'u1138A',
      transliteration: 'E', phonetic: 'e (as in get)',
      kannadaEquivalent: 'ಎ', malayalamEquivalent: 'എ',
      category: TuluCategory.swara, orderIndex: 10,
      exampleWord: 'Enk', exampleMeaning: 'Me',
    ),
    TuluCharacter(
      codepoint: 0x1138B, character: '𑎋', glyphName: 'u1138B',
      transliteration: 'EE', phonetic: 'ay (as in play)',
      kannadaEquivalent: 'ಏ', malayalamEquivalent: 'ഏ',
      category: TuluCategory.swara, orderIndex: 11,
      exampleWord: 'Eelu', exampleMeaning: 'Seven',
    ),
    TuluCharacter(
      codepoint: 0x1138C, character: '𑎌', glyphName: 'u1138C',
      transliteration: 'AI', phonetic: 'ai (as in eye)',
      kannadaEquivalent: 'ಐ', malayalamEquivalent: 'ഐ',
      category: TuluCategory.swara, orderIndex: 12,
    ),
    TuluCharacter(
      codepoint: 0x1138D, character: '𑎍', glyphName: 'u1138D',
      transliteration: 'O', phonetic: 'o (as in go)',
      kannadaEquivalent: 'ಒ', malayalamEquivalent: 'ഒ',
      category: TuluCategory.swara, orderIndex: 13,
      exampleWord: 'Ondu', exampleMeaning: 'One',
    ),
    TuluCharacter(
      codepoint: 0x1138E, character: '𑎎', glyphName: 'u1138E',
      transliteration: 'OO', phonetic: 'oh (long o)',
      kannadaEquivalent: 'ಓ', malayalamEquivalent: 'ഓ',
      category: TuluCategory.swara, orderIndex: 14,
    ),
    TuluCharacter(
      codepoint: 0x1138F, character: '𑎏', glyphName: 'u1138F',
      transliteration: 'AU', phonetic: 'au (as in out)',
      kannadaEquivalent: 'ಔ', malayalamEquivalent: 'ഔ',
      category: TuluCategory.swara, orderIndex: 15,
    ),
  ];

  // ══════════════════════════════════════════════
  //  VYANJANAS (Consonants) — U+11390 to U+113B5
  // ══════════════════════════════════════════════
  static const List<TuluCharacter> vyanjanas = [
    // Ka-varga (Velar)
    TuluCharacter(
      codepoint: 0x11390, character: '𑎐', glyphName: 'u11390',
      transliteration: 'KA', phonetic: 'ka (as in kite)',
      kannadaEquivalent: 'ಕ', malayalamEquivalent: 'ക',
      category: TuluCategory.vyanjana, orderIndex: 0,
      exampleWord: 'Kadal', exampleMeaning: 'Sea',
    ),
    TuluCharacter(
      codepoint: 0x11391, character: '𑎑', glyphName: 'u11391',
      transliteration: 'KHA', phonetic: 'kha (aspirated k)',
      kannadaEquivalent: 'ಖ', malayalamEquivalent: 'ഖ',
      category: TuluCategory.vyanjana, orderIndex: 1,
    ),
    TuluCharacter(
      codepoint: 0x11392, character: '𑎒', glyphName: 'u11392',
      transliteration: 'GA', phonetic: 'ga (as in go)',
      kannadaEquivalent: 'ಗ', malayalamEquivalent: 'ഗ',
      category: TuluCategory.vyanjana, orderIndex: 2,
      exampleWord: 'Gundel', exampleMeaning: 'Round',
    ),
    TuluCharacter(
      codepoint: 0x11393, character: '𑎓', glyphName: 'u11393',
      transliteration: 'GHA', phonetic: 'gha (aspirated g)',
      kannadaEquivalent: 'ಘ', malayalamEquivalent: 'ഘ',
      category: TuluCategory.vyanjana, orderIndex: 3,
    ),
    TuluCharacter(
      codepoint: 0x11394, character: '𑎔', glyphName: 'u11394',
      transliteration: 'NGA', phonetic: 'nga (nasal n)',
      kannadaEquivalent: 'ಙ', malayalamEquivalent: 'ങ',
      category: TuluCategory.vyanjana, orderIndex: 4,
    ),
    // Cha-varga (Palatal)
    TuluCharacter(
      codepoint: 0x11395, character: '𑎕', glyphName: 'u11395',
      transliteration: 'CA', phonetic: 'cha (as in church)',
      kannadaEquivalent: 'ಚ', malayalamEquivalent: 'ച',
      category: TuluCategory.vyanjana, orderIndex: 5,
    ),
    TuluCharacter(
      codepoint: 0x11396, character: '𑎖', glyphName: 'u11396',
      transliteration: 'CHA', phonetic: 'chha (aspirated ch)',
      kannadaEquivalent: 'ಛ', malayalamEquivalent: 'ഛ',
      category: TuluCategory.vyanjana, orderIndex: 6,
    ),
    TuluCharacter(
      codepoint: 0x11397, character: '𑎗', glyphName: 'u11397',
      transliteration: 'JA', phonetic: 'ja (as in jam)',
      kannadaEquivalent: 'ಜ', malayalamEquivalent: 'ജ',
      category: TuluCategory.vyanjana, orderIndex: 7,
      exampleWord: 'Jal', exampleMeaning: 'Water',
    ),
    TuluCharacter(
      codepoint: 0x11398, character: '𑎘', glyphName: 'u11398',
      transliteration: 'JHA', phonetic: 'jha (aspirated j)',
      kannadaEquivalent: 'ಝ', malayalamEquivalent: 'ഝ',
      category: TuluCategory.vyanjana, orderIndex: 8,
    ),
    TuluCharacter(
      codepoint: 0x11399, character: '𑎙', glyphName: 'u11399',
      transliteration: 'NYA', phonetic: 'nya (as in canyon)',
      kannadaEquivalent: 'ಞ', malayalamEquivalent: 'ഞ',
      category: TuluCategory.vyanjana, orderIndex: 9,
    ),
    // Ta-varga (Retroflex)
    TuluCharacter(
      codepoint: 0x1139A, character: '𑎚', glyphName: 'u1139A',
      transliteration: 'TTA', phonetic: 'ta (retroflex t)',
      kannadaEquivalent: 'ಟ', malayalamEquivalent: 'ട',
      category: TuluCategory.vyanjana, orderIndex: 10,
    ),
    TuluCharacter(
      codepoint: 0x1139B, character: '𑎛', glyphName: 'u1139B',
      transliteration: 'TTHA', phonetic: 'ttha (aspirated retroflex)',
      kannadaEquivalent: 'ಠ', malayalamEquivalent: 'ഠ',
      category: TuluCategory.vyanjana, orderIndex: 11,
    ),
    TuluCharacter(
      codepoint: 0x1139C, character: '𑎜', glyphName: 'u1139C',
      transliteration: 'DDA', phonetic: 'da (retroflex d)',
      kannadaEquivalent: 'ಡ', malayalamEquivalent: 'ഡ',
      category: TuluCategory.vyanjana, orderIndex: 12,
    ),
    TuluCharacter(
      codepoint: 0x1139D, character: '𑎝', glyphName: 'u1139D',
      transliteration: 'DDHA', phonetic: 'ddha (aspirated retroflex d)',
      kannadaEquivalent: 'ಢ', malayalamEquivalent: 'ഢ',
      category: TuluCategory.vyanjana, orderIndex: 13,
    ),
    TuluCharacter(
      codepoint: 0x1139E, character: '𑎞', glyphName: 'u1139E',
      transliteration: 'NNA', phonetic: 'nna (retroflex n)',
      kannadaEquivalent: 'ಣ', malayalamEquivalent: 'ണ',
      category: TuluCategory.vyanjana, orderIndex: 14,
    ),
    // Ta-varga (Dental)
    TuluCharacter(
      codepoint: 0x1139F, character: '𑎟', glyphName: 'u1139F',
      transliteration: 'TA', phonetic: 'ta (dental t)',
      kannadaEquivalent: 'ತ', malayalamEquivalent: 'ത',
      category: TuluCategory.vyanjana, orderIndex: 15,
    ),
    TuluCharacter(
      codepoint: 0x113A0, character: '𑎠', glyphName: 'u113A0',
      transliteration: 'THA', phonetic: 'tha (aspirated dental)',
      kannadaEquivalent: 'ಥ', malayalamEquivalent: 'ഥ',
      category: TuluCategory.vyanjana, orderIndex: 16,
    ),
    TuluCharacter(
      codepoint: 0x113A1, character: '𑎡', glyphName: 'u113A1',
      transliteration: 'DA', phonetic: 'da (dental d)',
      kannadaEquivalent: 'ದ', malayalamEquivalent: 'ദ',
      category: TuluCategory.vyanjana, orderIndex: 17,
    ),
    TuluCharacter(
      codepoint: 0x113A2, character: '𑎢', glyphName: 'u113A2',
      transliteration: 'DHA', phonetic: 'dha (aspirated dental d)',
      kannadaEquivalent: 'ಧ', malayalamEquivalent: 'ധ',
      category: TuluCategory.vyanjana, orderIndex: 18,
    ),
    TuluCharacter(
      codepoint: 0x113A3, character: '𑎣', glyphName: 'u113A3',
      transliteration: 'NA', phonetic: 'na (as in name)',
      kannadaEquivalent: 'ನ', malayalamEquivalent: 'ന',
      category: TuluCategory.vyanjana, orderIndex: 19,
      exampleWord: 'Neer', exampleMeaning: 'Water',
    ),
    // Pa-varga (Labial)
    TuluCharacter(
      codepoint: 0x113A4, character: '𑎤', glyphName: 'u113A4',
      transliteration: 'PA', phonetic: 'pa (as in park)',
      kannadaEquivalent: 'ಪ', malayalamEquivalent: 'പ',
      category: TuluCategory.vyanjana, orderIndex: 20,
      exampleWord: 'Paavu', exampleMeaning: 'Snake',
    ),
    TuluCharacter(
      codepoint: 0x113A5, character: '𑎥', glyphName: 'u113A5',
      transliteration: 'PHA', phonetic: 'pha (aspirated p)',
      kannadaEquivalent: 'ಫ', malayalamEquivalent: 'ഫ',
      category: TuluCategory.vyanjana, orderIndex: 21,
    ),
    TuluCharacter(
      codepoint: 0x113A6, character: '𑎦', glyphName: 'u113A6',
      transliteration: 'BA', phonetic: 'ba (as in bat)',
      kannadaEquivalent: 'ಬ', malayalamEquivalent: 'ബ',
      category: TuluCategory.vyanjana, orderIndex: 22,
      exampleWord: 'Bale', exampleMeaning: 'Banana',
    ),
    TuluCharacter(
      codepoint: 0x113A7, character: '𑎧', glyphName: 'u113A7',
      transliteration: 'BHA', phonetic: 'bha (aspirated b)',
      kannadaEquivalent: 'ಭ', malayalamEquivalent: 'ഭ',
      category: TuluCategory.vyanjana, orderIndex: 23,
    ),
    TuluCharacter(
      codepoint: 0x113A8, character: '𑎨', glyphName: 'u113A8',
      transliteration: 'MA', phonetic: 'ma (as in mat)',
      kannadaEquivalent: 'ಮ', malayalamEquivalent: 'മ',
      category: TuluCategory.vyanjana, orderIndex: 24,
      exampleWord: 'Maram', exampleMeaning: 'Tree',
    ),
    // Antah-stha (Semi-vowels)
    TuluCharacter(
      codepoint: 0x113A9, character: '𑎩', glyphName: 'u113A9',
      transliteration: 'YA', phonetic: 'ya (as in yes)',
      kannadaEquivalent: 'ಯ', malayalamEquivalent: 'യ',
      category: TuluCategory.vyanjana, orderIndex: 25,
    ),
    TuluCharacter(
      codepoint: 0x113AA, character: '𑎪', glyphName: 'u113AA',
      transliteration: 'RA', phonetic: 'ra (as in run)',
      kannadaEquivalent: 'ರ', malayalamEquivalent: 'ര',
      category: TuluCategory.vyanjana, orderIndex: 26,
    ),
    TuluCharacter(
      codepoint: 0x113AB, character: '𑎫', glyphName: 'u113AB',
      transliteration: 'RRA', phonetic: 'rra (hard r)',
      kannadaEquivalent: 'ಱ', malayalamEquivalent: 'റ',
      category: TuluCategory.vyanjana, orderIndex: 27,
    ),
    TuluCharacter(
      codepoint: 0x113AC, character: '𑎬', glyphName: 'u113AC',
      transliteration: 'LA', phonetic: 'la (as in lamp)',
      kannadaEquivalent: 'ಲ', malayalamEquivalent: 'ല',
      category: TuluCategory.vyanjana, orderIndex: 28,
    ),
    TuluCharacter(
      codepoint: 0x113AD, character: '𑎭', glyphName: 'u113AD',
      transliteration: 'LLA', phonetic: 'lla (retroflex l)',
      kannadaEquivalent: 'ಳ', malayalamEquivalent: 'ള',
      category: TuluCategory.vyanjana, orderIndex: 29,
    ),
    TuluCharacter(
      codepoint: 0x113AE, character: '𑎮', glyphName: 'u113AE',
      transliteration: 'LLLA', phonetic: 'zha (as in Malayalam zha)',
      kannadaEquivalent: 'ೞ', malayalamEquivalent: 'ഴ',
      category: TuluCategory.vyanjana, orderIndex: 30,
    ),
    TuluCharacter(
      codepoint: 0x113AF, character: '𑎯', glyphName: 'u113AF',
      transliteration: 'VA', phonetic: 'va (as in van)',
      kannadaEquivalent: 'ವ', malayalamEquivalent: 'വ',
      category: TuluCategory.vyanjana, orderIndex: 31,
    ),
    // Ushma (Sibilants)
    TuluCharacter(
      codepoint: 0x113B0, character: '𑎰', glyphName: 'u113B0',
      transliteration: 'SHA', phonetic: 'sha (as in ship)',
      kannadaEquivalent: 'ಶ', malayalamEquivalent: 'ശ',
      category: TuluCategory.vyanjana, orderIndex: 32,
    ),
    TuluCharacter(
      codepoint: 0x113B1, character: '𑎱', glyphName: 'u113B1',
      transliteration: 'SSA', phonetic: 'sha (retroflex sh)',
      kannadaEquivalent: 'ಷ', malayalamEquivalent: 'ഷ',
      category: TuluCategory.vyanjana, orderIndex: 33,
    ),
    TuluCharacter(
      codepoint: 0x113B2, character: '𑎲', glyphName: 'u113B2',
      transliteration: 'SA', phonetic: 'sa (as in sun)',
      kannadaEquivalent: 'ಸ', malayalamEquivalent: 'സ',
      category: TuluCategory.vyanjana, orderIndex: 34,
      exampleWord: 'Soorya', exampleMeaning: 'Sun',
    ),
    TuluCharacter(
      codepoint: 0x113B3, character: '𑎳', glyphName: 'u113B3',
      transliteration: 'HA', phonetic: 'ha (as in hat)',
      kannadaEquivalent: 'ಹ', malayalamEquivalent: 'ഹ',
      category: TuluCategory.vyanjana, orderIndex: 35,
    ),
  ];

  // ══════════════════════════════════════════════
  //  VOWEL SIGNS (Matras) — U+113B7 to U+113CA
  // ══════════════════════════════════════════════
  static const List<TuluCharacter> vowelSigns = [
    TuluCharacter(
      codepoint: 0x113B7, character: '𑎷', glyphName: 'u113B7',
      transliteration: 'AA sign', phonetic: 'aa matra',
      kannadaEquivalent: 'ಾ', malayalamEquivalent: 'ാ',
      category: TuluCategory.gunithakshara, orderIndex: 0,
    ),
    TuluCharacter(
      codepoint: 0x113B8, character: '𑎸', glyphName: 'u113B8',
      transliteration: 'I sign', phonetic: 'i matra',
      kannadaEquivalent: 'ಿ', malayalamEquivalent: 'ി',
      category: TuluCategory.gunithakshara, orderIndex: 1,
    ),
    TuluCharacter(
      codepoint: 0x113B9, character: '𑎹', glyphName: 'u113B9',
      transliteration: 'II sign', phonetic: 'ee matra',
      kannadaEquivalent: 'ೀ', malayalamEquivalent: 'ീ',
      category: TuluCategory.gunithakshara, orderIndex: 2,
    ),
    TuluCharacter(
      codepoint: 0x113BA, character: '𑎺', glyphName: 'u113BA',
      transliteration: 'U sign', phonetic: 'u matra',
      kannadaEquivalent: 'ು', malayalamEquivalent: 'ു',
      category: TuluCategory.gunithakshara, orderIndex: 3,
    ),
    TuluCharacter(
      codepoint: 0x113BB, character: '𑎻', glyphName: 'u113BB',
      transliteration: 'UU sign', phonetic: 'uu matra',
      kannadaEquivalent: 'ೂ', malayalamEquivalent: 'ൂ',
      category: TuluCategory.gunithakshara, orderIndex: 4,
    ),
    TuluCharacter(
      codepoint: 0x113BC, character: '𑎼', glyphName: 'u113BC',
      transliteration: 'Vocalic R sign', phonetic: 'ri matra',
      kannadaEquivalent: 'ೃ', malayalamEquivalent: 'ൃ',
      category: TuluCategory.gunithakshara, orderIndex: 5,
    ),
    TuluCharacter(
      codepoint: 0x113BD, character: '𑎽', glyphName: 'u113BD',
      transliteration: 'Vocalic RR sign', phonetic: 'ree matra',
      kannadaEquivalent: 'ೄ', malayalamEquivalent: 'ൄ',
      category: TuluCategory.gunithakshara, orderIndex: 6,
    ),
    TuluCharacter(
      codepoint: 0x113BE, character: '𑎾', glyphName: 'u113BE',
      transliteration: 'Vocalic L sign', phonetic: 'lri matra',
      kannadaEquivalent: 'ೢ', malayalamEquivalent: 'ൢ',
      category: TuluCategory.gunithakshara, orderIndex: 7,
    ),
    TuluCharacter(
      codepoint: 0x113BF, character: '𑎿', glyphName: 'u113BF',
      transliteration: 'Vocalic LL sign', phonetic: 'lree matra',
      kannadaEquivalent: 'ೣ', malayalamEquivalent: 'ൣ',
      category: TuluCategory.gunithakshara, orderIndex: 8,
    ),
    TuluCharacter(
      codepoint: 0x113C0, character: '𑏀', glyphName: 'u113C0',
      transliteration: 'E sign', phonetic: 'e matra',
      kannadaEquivalent: 'ೆ', malayalamEquivalent: 'െ',
      category: TuluCategory.gunithakshara, orderIndex: 9,
    ),
    TuluCharacter(
      codepoint: 0x113C1, character: '𑏁', glyphName: 'u113C1',
      transliteration: 'EE sign', phonetic: 'ee matra',
      kannadaEquivalent: 'ೇ', malayalamEquivalent: 'േ',
      category: TuluCategory.gunithakshara, orderIndex: 10,
    ),
    TuluCharacter(
      codepoint: 0x113C2, character: '𑏂', glyphName: 'u113C2',
      transliteration: 'AI sign', phonetic: 'ai matra',
      kannadaEquivalent: 'ೈ', malayalamEquivalent: 'ൈ',
      category: TuluCategory.gunithakshara, orderIndex: 11,
    ),
    TuluCharacter(
      codepoint: 0x113C5, character: '𑏅', glyphName: 'u113C5',
      transliteration: 'O sign', phonetic: 'o matra',
      kannadaEquivalent: 'ೊ', malayalamEquivalent: 'ൊ',
      category: TuluCategory.gunithakshara, orderIndex: 12,
    ),
    TuluCharacter(
      codepoint: 0x113C6, character: '𑏆', glyphName: 'u113C6',
      transliteration: 'OO sign', phonetic: 'oo matra',
      kannadaEquivalent: 'ೋ', malayalamEquivalent: 'ോ',
      category: TuluCategory.gunithakshara, orderIndex: 13,
    ),
    TuluCharacter(
      codepoint: 0x113C7, character: '𑏇', glyphName: 'u113C7',
      transliteration: 'AU sign', phonetic: 'au matra',
      kannadaEquivalent: 'ೌ', malayalamEquivalent: 'ൌ',
      category: TuluCategory.gunithakshara, orderIndex: 14,
    ),
    TuluCharacter(
      codepoint: 0x113C8, character: '𑏈', glyphName: 'u113C8',
      transliteration: 'Anusvara', phonetic: 'am (nasal)',
      kannadaEquivalent: 'ಂ', malayalamEquivalent: 'ം',
      category: TuluCategory.gunithakshara, orderIndex: 15,
    ),
    TuluCharacter(
      codepoint: 0x113C9, character: '𑏉', glyphName: 'u113C9',
      transliteration: 'Visarga', phonetic: 'ah',
      kannadaEquivalent: 'ಃ', malayalamEquivalent: 'ഃ',
      category: TuluCategory.gunithakshara, orderIndex: 16,
    ),
    TuluCharacter(
      codepoint: 0x113CA, character: '𑏊', glyphName: 'u113CA',
      transliteration: 'Virama', phonetic: 'halant (vowel killer)',
      kannadaEquivalent: '್', malayalamEquivalent: '്',
      category: TuluCategory.gunithakshara, orderIndex: 17,
    ),
  ];

  // ══════════════════════════════════════════════
  //  SPECIAL SIGNS — U+113CC to U+113CF, U+113D7-D8
  // ══════════════════════════════════════════════
  static const List<TuluCharacter> specialSigns = [
    TuluCharacter(
      codepoint: 0x113CC, character: '𑏌', glyphName: 'u113CC',
      transliteration: 'Jihvamuliya', phonetic: 'special sign',
      kannadaEquivalent: '', malayalamEquivalent: '',
      category: TuluCategory.kootezhuthu, orderIndex: 0,
    ),
    TuluCharacter(
      codepoint: 0x113CD, character: '𑏍', glyphName: 'u113CD',
      transliteration: 'Upadhmaniya', phonetic: 'special sign',
      kannadaEquivalent: '', malayalamEquivalent: '',
      category: TuluCategory.kootezhuthu, orderIndex: 1,
    ),
    TuluCharacter(
      codepoint: 0x113CE, character: '𑏎', glyphName: 'u113CE',
      transliteration: 'Siddham', phonetic: 'invocation mark',
      kannadaEquivalent: '', malayalamEquivalent: '',
      category: TuluCategory.kootezhuthu, orderIndex: 2,
    ),
    TuluCharacter(
      codepoint: 0x113CF, character: '𑏏', glyphName: 'u113CF',
      transliteration: 'Danda', phonetic: 'sentence end marker',
      kannadaEquivalent: '।', malayalamEquivalent: '।',
      category: TuluCategory.kootezhuthu, orderIndex: 3,
    ),
    TuluCharacter(
      codepoint: 0x113D7, character: '𑏗', glyphName: 'u113D7',
      transliteration: 'Number Sign', phonetic: 'number marker',
      kannadaEquivalent: '', malayalamEquivalent: '',
      category: TuluCategory.numeral, orderIndex: 0,
    ),
    TuluCharacter(
      codepoint: 0x113D8, character: '𑏘', glyphName: 'u113D8',
      transliteration: 'Fraction Sign', phonetic: 'fraction marker',
      kannadaEquivalent: '', malayalamEquivalent: '',
      category: TuluCategory.numeral, orderIndex: 1,
    ),
  ];

  /// Get all characters combined
  static List<TuluCharacter> get allCharacters => [
    ...swaras,
    ...vyanjanas,
    ...vowelSigns,
    ...specialSigns,
  ];

  /// Get characters by category
  static List<TuluCharacter> getByCategory(TuluCategory category) {
    return allCharacters.where((c) => c.category == category).toList();
  }

  /// Category metadata for display
  static const List<Map<String, dynamic>> categories = [
    {
      'category': TuluCategory.swara,
      'title': 'Swaras',
      'subtitle': 'Vowels (ಸ್ವರಗಳು / സ്വരങ്ങൾ)',
      'icon': '🅰️',
      'count': 16,
    },
    {
      'category': TuluCategory.vyanjana,
      'title': 'Vyanjanas',
      'subtitle': 'Consonants (ವ್ಯಂಜನಗಳು / വ്യഞ്ജനങ്ങൾ)',
      'icon': '🔤',
      'count': 36,
    },
    {
      'category': TuluCategory.gunithakshara,
      'title': 'Gunithakshara',
      'subtitle': 'Vowel Signs & Matras (ಗುಣಿತಾಕ್ಷರ)',
      'icon': '✍️',
      'count': 18,
    },
    {
      'category': TuluCategory.kootezhuthu,
      'title': 'Special Signs',
      'subtitle': 'Conjuncts & Marks (ವಿಶೇಷ ಚಿಹ್ನೆಗಳು)',
      'icon': '🔣',
      'count': 4,
    },
    {
      'category': TuluCategory.numeral,
      'title': 'Numerals',
      'subtitle': 'Numbers (ಸಂಖ್ಯೆಗಳು / അക്കങ്ങൾ)',
      'icon': '🔢',
      'count': 2,
    },
  ];
}

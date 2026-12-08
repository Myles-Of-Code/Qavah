/// Mood category available in Qavah's Mood & Word companion.
class QavahMoodDefinition {
  const QavahMoodDefinition({
    required this.key,
    required this.label,
    required this.tagTitle,
    required this.shortPrompt,
  });

  final String key;
  final String label;
  final String tagTitle;
  final String shortPrompt;
}

/// Layer-1 curated recommendation pointing to exact KJV coordinates and a
/// Strong's lexicon anchor.
///
/// The actual Scripture text is NEVER generated or modified by AI; it is always
/// loaded verbatim from Qavah's bundled read-only KJV SQLite database.
class MoodWordRecommendation {
  const MoodWordRecommendation({
    required this.id,
    required this.moodKey,
    required this.minIntensity,
    required this.maxIntensity,
    required this.bookId,
    required this.bookName,
    required this.chapter,
    required this.verseStart,
    required this.verseEnd,
    required this.strongsId,
    required this.strongsLabel,
    required this.pastoralNote,
  });

  final String id;
  final String moodKey;
  final int minIntensity;
  final int maxIntensity;
  final int bookId;
  final String bookName;
  final int chapter;
  final int verseStart;
  final int verseEnd;
  final String strongsId;
  final String strongsLabel;
  final String pastoralNote;

  String get reference => verseStart == verseEnd
      ? '$bookName $chapter:$verseStart'
      : '$bookName $chapter:$verseStart–$verseEnd';
}

/// Offline-first Layer-1 verified KJV Mood & Word recommendation engine.
abstract final class MoodWordCatalog {
  static const List<QavahMoodDefinition> moods = [
    QavahMoodDefinition(
      key: 'anxious',
      label: 'Anxious',
      tagTitle: 'Word for an anxious heart',
      shortPrompt: 'Feeling unsettled, hurried, or weighed down by worry.',
    ),
    QavahMoodDefinition(
      key: 'weary',
      label: 'Weary',
      tagTitle: 'Word for a weary soul',
      shortPrompt: 'Tired in body or spirit and needing quiet rest.',
    ),
    QavahMoodDefinition(
      key: 'grateful',
      label: 'Grateful',
      tagTitle: 'Word for a grateful spirit',
      shortPrompt: 'Noticing mercy, provision, and quiet faithfulness.',
    ),
    QavahMoodDefinition(
      key: 'peaceful',
      label: 'Peaceful',
      tagTitle: 'Word for a peaceful mind',
      shortPrompt: 'Grounded in stillness and calm assurance.',
    ),
    QavahMoodDefinition(
      key: 'seeking',
      label: 'Seeking',
      tagTitle: 'Word for seeking direction',
      shortPrompt: 'Asking God for clarity, wisdom, and steady steps.',
    ),
    QavahMoodDefinition(
      key: 'grieving',
      label: 'Grieving',
      tagTitle: 'Word for a grieving heart',
      shortPrompt: 'Carrying sorrow, loss, or quiet heaviness.',
    ),
    QavahMoodDefinition(
      key: 'hopeful',
      label: 'Hopeful',
      tagTitle: 'Word for a hopeful heart',
      shortPrompt: 'Waiting expectantly on God’s promises.',
    ),
    QavahMoodDefinition(
      key: 'conflicted',
      label: 'Conflicted',
      tagTitle: 'Word for a torn heart',
      shortPrompt: 'Holding tension between competing thoughts or pressures.',
    ),
  ];

  static const List<MoodWordRecommendation> recommendations = [
    // ANXIOUS (1-3, 4-7, 8-10)
    MoodWordRecommendation(
      id: 'anxious_low',
      moodKey: 'anxious',
      minIntensity: 1,
      maxIntensity: 3,
      bookId: 60,
      bookName: '1 Peter',
      chapter: 5,
      verseStart: 7,
      verseEnd: 7,
      strongsId: 'G3308',
      strongsLabel: 'G3308 · Merimna',
      pastoralNote:
          'Name the small concern plainly before God and release it before it grows heavier.',
    ),
    MoodWordRecommendation(
      id: 'anxious_mid',
      moodKey: 'anxious',
      minIntensity: 4,
      maxIntensity: 7,
      bookId: 50,
      bookName: 'Philippians',
      chapter: 4,
      verseStart: 6,
      verseEnd: 7,
      strongsId: 'G1515',
      strongsLabel: 'G1515 · Eirene',
      pastoralNote:
          'Bring each specific worry into prayer with gratitude—peace guards the mind before circumstances even shift.',
    ),
    MoodWordRecommendation(
      id: 'anxious_high',
      moodKey: 'anxious',
      minIntensity: 8,
      maxIntensity: 10,
      bookId: 23,
      bookName: 'Isaiah',
      chapter: 41,
      verseStart: 10,
      verseEnd: 10,
      strongsId: 'H2388',
      strongsLabel: 'H2388 · Chazaq',
      pastoralNote:
          'Breathe slowly and read this promise twice: God upholds you right inside the storm.',
    ),

    // WEARY (1-3, 4-7, 8-10)
    MoodWordRecommendation(
      id: 'weary_low',
      moodKey: 'weary',
      minIntensity: 1,
      maxIntensity: 3,
      bookId: 19,
      bookName: 'Psalms',
      chapter: 23,
      verseStart: 2,
      verseEnd: 3,
      strongsId: 'H7725',
      strongsLabel: 'H7725 · Shub',
      pastoralNote:
          'Pause briefly without guilt—restoration is part of the Shepherd’s leading, not an interruption.',
    ),
    MoodWordRecommendation(
      id: 'weary_mid',
      moodKey: 'weary',
      minIntensity: 4,
      maxIntensity: 7,
      bookId: 40,
      bookName: 'Matthew',
      chapter: 11,
      verseStart: 28,
      verseEnd: 29,
      strongsId: 'G373',
      strongsLabel: 'G373 · Anapauo',
      pastoralNote:
          'You do not have to carry today alone. Rest is offered as a gift, not earned after everything is finished.',
    ),
    MoodWordRecommendation(
      id: 'weary_high',
      moodKey: 'weary',
      minIntensity: 8,
      maxIntensity: 10,
      bookId: 23,
      bookName: 'Isaiah',
      chapter: 40,
      verseStart: 29,
      verseEnd: 31,
      strongsId: 'H6960',
      strongsLabel: 'H6960 · Qavah',
      pastoralNote:
          'When strength feels completely spent, waiting quietly upon the Lord exchanges your exhaustion for His endurance.',
    ),

    // GRATEFUL
    MoodWordRecommendation(
      id: 'grateful_low',
      moodKey: 'grateful',
      minIntensity: 1,
      maxIntensity: 3,
      bookId: 52,
      bookName: '1 Thessalonians',
      chapter: 5,
      verseStart: 18,
      verseEnd: 18,
      strongsId: 'G2168',
      strongsLabel: 'G2168 · Eucharisteo',
      pastoralNote:
          'Even quiet gratitude trains the heart to notice God’s steady presence in ordinary hours.',
    ),
    MoodWordRecommendation(
      id: 'grateful_mid',
      moodKey: 'grateful',
      minIntensity: 4,
      maxIntensity: 7,
      bookId: 19,
      bookName: 'Psalms',
      chapter: 28,
      verseStart: 7,
      verseEnd: 7,
      strongsId: 'H3034',
      strongsLabel: 'H3034 · Yadah',
      pastoralNote:
          'Anchor this season of gratitude by naming three specific mercies in your private journal today.',
    ),
    MoodWordRecommendation(
      id: 'grateful_high',
      moodKey: 'grateful',
      minIntensity: 8,
      maxIntensity: 10,
      bookId: 19,
      bookName: 'Psalms',
      chapter: 103,
      verseStart: 1,
      verseEnd: 2,
      strongsId: 'H1288',
      strongsLabel: 'H1288 · Barak',
      pastoralNote:
          'Turn overflowing thankfulness into spoken praise and remembrance of His faithfulness.',
    ),

    // PEACEFUL
    MoodWordRecommendation(
      id: 'peaceful_low',
      moodKey: 'peaceful',
      minIntensity: 1,
      maxIntensity: 3,
      bookId: 19,
      bookName: 'Psalms',
      chapter: 46,
      verseStart: 10,
      verseEnd: 10,
      strongsId: 'H7503',
      strongsLabel: 'H7503 · Raphah',
      pastoralNote:
          'Let your hands open in stillness—being quiet before God needs no performance.',
    ),
    MoodWordRecommendation(
      id: 'peaceful_mid',
      moodKey: 'peaceful',
      minIntensity: 4,
      maxIntensity: 7,
      bookId: 23,
      bookName: 'Isaiah',
      chapter: 26,
      verseStart: 3,
      verseEnd: 3,
      strongsId: 'H7965',
      strongsLabel: 'H7965 · Shalom',
      pastoralNote:
          'Steadfast focus on God sustains shalom—wholeness and quietness that outlasts changing news.',
    ),
    MoodWordRecommendation(
      id: 'peaceful_high',
      moodKey: 'peaceful',
      minIntensity: 8,
      maxIntensity: 10,
      bookId: 43,
      bookName: 'John',
      chapter: 14,
      verseStart: 27,
      verseEnd: 27,
      strongsId: 'G1515',
      strongsLabel: 'G1515 · Eirene',
      pastoralNote:
          'Receive Christ’s peace with open hands, and consider praying for someone in your circle who needs calm today.',
    ),

    // SEEKING
    MoodWordRecommendation(
      id: 'seeking_low',
      moodKey: 'seeking',
      minIntensity: 1,
      maxIntensity: 3,
      bookId: 19,
      bookName: 'Psalms',
      chapter: 119,
      verseStart: 105,
      verseEnd: 105,
      strongsId: 'H5216',
      strongsLabel: 'H5216 · Ner',
      pastoralNote:
          'Scripture often illuminates the very next step rather than the entire road—walk faithfully in what is clear.',
    ),
    MoodWordRecommendation(
      id: 'seeking_mid',
      moodKey: 'seeking',
      minIntensity: 4,
      maxIntensity: 7,
      bookId: 59,
      bookName: 'James',
      chapter: 1,
      verseStart: 5,
      verseEnd: 5,
      strongsId: 'G4678',
      strongsLabel: 'G4678 · Sophia',
      pastoralNote:
          'Ask plainly for clarity on your next step without fear of getting it wrong.',
    ),
    MoodWordRecommendation(
      id: 'seeking_high',
      moodKey: 'seeking',
      minIntensity: 8,
      maxIntensity: 10,
      bookId: 20,
      bookName: 'Proverbs',
      chapter: 3,
      verseStart: 5,
      verseEnd: 6,
      strongsId: 'H982',
      strongsLabel: 'H982 · Batach',
      pastoralNote:
          'Surrender the need to foresee every outcome; entrust the whole decision to God in unhurried prayer.',
    ),

    // GRIEVING
    MoodWordRecommendation(
      id: 'grieving_low',
      moodKey: 'grieving',
      minIntensity: 1,
      maxIntensity: 3,
      bookId: 19,
      bookName: 'Psalms',
      chapter: 147,
      verseStart: 3,
      verseEnd: 3,
      strongsId: 'H7495',
      strongsLabel: 'H7495 · Rapha',
      pastoralNote:
          'God tends tender places slowly and gently—bring honest sorrow into His presence without rushing past it.',
    ),
    MoodWordRecommendation(
      id: 'grieving_mid',
      moodKey: 'grieving',
      minIntensity: 4,
      maxIntensity: 7,
      bookId: 19,
      bookName: 'Psalms',
      chapter: 34,
      verseStart: 18,
      verseEnd: 18,
      strongsId: 'H7138',
      strongsLabel: 'H7138 · Qarob',
      pastoralNote:
          'God draws nearest in sorrow. Sit quietly with this verse—no polished words are required.',
    ),
    MoodWordRecommendation(
      id: 'grieving_high',
      moodKey: 'grieving',
      minIntensity: 8,
      maxIntensity: 10,
      bookId: 47,
      bookName: '2 Corinthians',
      chapter: 1,
      verseStart: 3,
      verseEnd: 4,
      strongsId: 'G3874',
      strongsLabel: 'G3874 · Paraklesis',
      pastoralNote:
          'In deep grief, lean on the God of all comfort—and let trusted believers carry you in prayer today.',
    ),

    // HOPEFUL
    MoodWordRecommendation(
      id: 'hopeful_low',
      moodKey: 'hopeful',
      minIntensity: 1,
      maxIntensity: 3,
      bookId: 25,
      bookName: 'Lamentations',
      chapter: 3,
      verseStart: 22,
      verseEnd: 23,
      strongsId: 'H2617',
      strongsLabel: 'H2617 · Chesed',
      pastoralNote:
          'Even a flicker of hope rests on mercies that begin fresh every single morning.',
    ),
    MoodWordRecommendation(
      id: 'hopeful_mid',
      moodKey: 'hopeful',
      minIntensity: 4,
      maxIntensity: 7,
      bookId: 45,
      bookName: 'Romans',
      chapter: 15,
      verseStart: 13,
      verseEnd: 13,
      strongsId: 'G1680',
      strongsLabel: 'G1680 · Elpis',
      pastoralNote:
          'Biblical hope is anchored in God’s character rather than shifting circumstances.',
    ),
    MoodWordRecommendation(
      id: 'hopeful_high',
      moodKey: 'hopeful',
      minIntensity: 8,
      maxIntensity: 10,
      bookId: 58,
      bookName: 'Hebrews',
      chapter: 6,
      verseStart: 19,
      verseEnd: 19,
      strongsId: 'G45',
      strongsLabel: 'G45 · Agkura',
      pastoralNote:
          'Hold fast to this anchor of the soul and share encouragement with someone waiting on God today.',
    ),

    // CONFLICTED
    MoodWordRecommendation(
      id: 'conflicted_low',
      moodKey: 'conflicted',
      minIntensity: 1,
      maxIntensity: 3,
      bookId: 51,
      bookName: 'Colossians',
      chapter: 3,
      verseStart: 15,
      verseEnd: 15,
      strongsId: 'G1018',
      strongsLabel: 'G1018 · Brabeuo',
      pastoralNote:
          'Let the peace of Christ act as umpire in the quiet decision before you.',
    ),
    MoodWordRecommendation(
      id: 'conflicted_mid',
      moodKey: 'conflicted',
      minIntensity: 4,
      maxIntensity: 7,
      bookId: 19,
      bookName: 'Psalms',
      chapter: 86,
      verseStart: 11,
      verseEnd: 11,
      strongsId: 'H3161',
      strongsLabel: 'H3161 · Yachad',
      pastoralNote:
          'Pray David’s honest request: “Unite my heart.” God welcomes undivided honesty even while your thoughts feel split.',
    ),
    MoodWordRecommendation(
      id: 'conflicted_high',
      moodKey: 'conflicted',
      minIntensity: 8,
      maxIntensity: 10,
      bookId: 19,
      bookName: 'Psalms',
      chapter: 139,
      verseStart: 23,
      verseEnd: 24,
      strongsId: 'H2713',
      strongsLabel: 'H2713 · Chaqar',
      pastoralNote:
          'Invite God’s gentle search into the tension—He leads with steadiness, never condemnation.',
    ),
  ];

  static QavahMoodDefinition moodByKey(String key) {
    final normalized = key.trim().toLowerCase();
    for (final m in moods) {
      if (m.key == normalized) return m;
    }
    return moods.first;
  }

  /// Resolves the exact Layer-1 curated KJV recommendation for [moodKey] and
  /// [intensity] (clamped safely to `1..10`).
  static MoodWordRecommendation resolve({
    required String moodKey,
    required int intensity,
  }) {
    final normalized = moodKey.trim().toLowerCase();
    final clamped = intensity.clamp(1, 10);
    for (final rec in recommendations) {
      if (rec.moodKey == normalized &&
          clamped >= rec.minIntensity &&
          clamped <= rec.maxIntensity) {
        return rec;
      }
    }
    return recommendations.first;
  }

  static String intensityBandLabel(int intensity) {
    final clamped = intensity.clamp(1, 10);
    if (clamped <= 3) return 'Gentle';
    if (clamped <= 7) return 'Steady';
    return 'Deep';
  }
}

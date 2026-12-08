import 'package:qavah_core/qavah_core.dart';
import 'package:test/test.dart';

void main() {
  test('MoodWordCatalog resolves every mood across all intensities 1..10', () {
    expect(MoodWordCatalog.moods.length, 8);
    expect(MoodWordCatalog.recommendations.length, 24);

    for (final mood in MoodWordCatalog.moods) {
      for (var intensity = 1; intensity <= 10; intensity++) {
        final rec = MoodWordCatalog.resolve(
          moodKey: mood.key,
          intensity: intensity,
        );
        expect(rec.moodKey, mood.key);
        expect(rec.bookId, inInclusiveRange(1, 66));
        expect(rec.chapter, greaterThan(0));
        expect(rec.verseStart, greaterThan(0));
        expect(rec.verseEnd, greaterThanOrEqualTo(rec.verseStart));
        expect(rec.strongsId, matches(RegExp(r'^[HG]\d+$')));
        expect(rec.pastoralNote, isNotEmpty);
      }
    }
  });

  test(
    'MoodWordCatalog clamps out-of-range intensity and falls back safely',
    () {
      final low = MoodWordCatalog.resolve(moodKey: 'anxious', intensity: -5);
      expect(low.id, 'anxious_low');

      final high = MoodWordCatalog.resolve(moodKey: 'anxious', intensity: 99);
      expect(high.id, 'anxious_high');

      final unknown = MoodWordCatalog.resolve(moodKey: 'unknown', intensity: 5);
      expect(unknown.bookId, inInclusiveRange(1, 66));

      expect(MoodWordCatalog.intensityBandLabel(2), 'Gentle');
      expect(MoodWordCatalog.intensityBandLabel(5), 'Steady');
      expect(MoodWordCatalog.intensityBandLabel(9), 'Deep');
    },
  );
}

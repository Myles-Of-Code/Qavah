import 'package:qavah_core/qavah_core.dart';
import 'package:test/test.dart';

void main() {
  group('PrayerScheduleEngine', () {
    test(
      'evaluates daily, weekdays, custom days, end dates, and skip exceptions',
      () {
        const weekdayPrayer = PrayerScheduleSpec(
          id: 'p-midday',
          title: 'Midday Intercession',
          timeOfDayMinutes: 12 * 60,
          recurrenceRule: 'weekdays',
          recurrenceEndDateIso: '2026-12-10',
          createdDateIso: '2026-12-07',
        );

        // Monday Dec 7, 2026
        expect(
          PrayerScheduleEngine.occursOnDate(
            weekdayPrayer,
            DateTime(2026, 12, 7),
          ),
          isTrue,
        );
        // Saturday Dec 12, 2026 (weekend & after end date)
        expect(
          PrayerScheduleEngine.occursOnDate(
            weekdayPrayer,
            DateTime(2026, 12, 12),
          ),
          isFalse,
        );
        // Friday Dec 11, 2026 (after end date Dec 10)
        expect(
          PrayerScheduleEngine.occursOnDate(
            weekdayPrayer,
            DateTime(2026, 12, 11),
          ),
          isFalse,
        );
        // Skipped single occurrence
        expect(
          PrayerScheduleEngine.occursOnDate(
            weekdayPrayer,
            DateTime(2026, 12, 8),
            exception: const PrayerExceptionSpec(
              prayerId: 'p-midday',
              dateIso: '2026-12-08',
              isSkipped: true,
            ),
          ),
          isFalse,
        );
      },
    );

    test(
      'finds next incomplete prayer across midnight and applies time overrides',
      () {
        const prayers = [
          PrayerScheduleSpec(
            id: 'dawn',
            title: 'Dawn Watch',
            timeOfDayMinutes: 5 * 60 + 30,
            recurrenceRule: 'daily',
          ),
          PrayerScheduleSpec(
            id: 'evening',
            title: 'Evening Examen',
            timeOfDayMinutes: 21 * 60 + 30,
            recurrenceRule: 'daily',
          ),
        ];

        // At 10:00 PM on Dec 7, next prayer rolls over to Dawn Watch on Dec 8
        final next = PrayerScheduleEngine.findNextPrayer(
          now: DateTime(2026, 12, 7, 22, 0),
          prayers: prayers,
          exceptions: const [
            PrayerExceptionSpec(
              prayerId: 'dawn',
              dateIso: '2026-12-08',
              overrideTimeMinutes: 6 * 60,
              overrideTitle: 'Late Dawn Watch',
            ),
          ],
          completedKeys: const {'dawn::2026-12-07', 'evening::2026-12-07'},
        );

        expect(next, isNotNull);
        expect(next!.dateIso, '2026-12-08');
        expect(next.title, 'Late Dawn Watch');
        expect(next.timeOfDayMinutes, 6 * 60);
      },
    );

    test('computes consecutive completion streak cleanly', () {
      final streak = PrayerScheduleEngine.computeStreakDays(
        today: DateTime(2026, 12, 8),
        datesWithAnyCompletionIso: const {
          '2026-12-06',
          '2026-12-07',
          '2026-12-08',
        },
      );
      expect(streak, 3);
    });
  });

  group('FastingPlanEngine', () {
    test(
      'generates inclusive days with verified theme scriptures and warns on destructive date edit',
      () {
        final days = FastingPlanEngine.generateDays(
          startDateIso: '2026-12-01',
          endDateIso: '2026-12-07',
          themeKey: 'clarity_wisdom',
        );
        expect(days.length, 7);
        expect(days.first.dayNumber, 1);
        expect(days.last.dayNumber, 7);
        expect(days.first.scriptureRef, 'James 1:5');

        final impact = FastingPlanEngine.analyzeDateRangeEdit(
          newStartDateIso: '2026-12-02',
          newEndDateIso: '2026-12-05',
          existingDays: const [
            (dateIso: '2026-12-01', hasUserData: true),
            (dateIso: '2026-12-02', hasUserData: false),
            (dateIso: '2026-12-06', hasUserData: false),
            (dateIso: '2026-12-07', hasUserData: true),
          ],
        );

        expect(impact.requiresDestructiveWarning, isTrue);
        expect(impact.droppedDatesWithUserNotes, ['2026-12-01', '2026-12-07']);
        expect(impact.preservedDateIsos, ['2026-12-02']);
      },
    );
  });

  group('QavahBackupArchive', () {
    test('serializes and parses versioned JSON backup cleanly', () {
      const archive = QavahBackupArchive(
        schemaVersion: QavahBackupArchive.currentSchemaVersion,
        exportedAtIso: '2026-12-08T09:00:00Z',
        appVersion: '1.0.0+1',
        prayers: [
          {'id': 'p1', 'title': 'Dawn Watch'},
        ],
        prayerCompletions: [],
        fastingPlans: [],
        fastingDays: [],
        calendarEvents: [],
        journalEntries: [
          {'id': 'j1', 'title': 'Quiet Trust', 'body': 'Isaiah 40:31'},
        ],
        savedScriptures: [],
        meditations: [],
        moodEntries: [],
      );

      final parsed = QavahBackupArchive.parseJson(archive.toPrettyJson());
      expect(parsed.schemaVersion, 1);
      expect(parsed.prayers.single['title'], 'Dawn Watch');
      expect(parsed.journalEntries.single['title'], 'Quiet Trust');
    });

    test('rejects unrecognized backup formats', () {
      expect(
        () => QavahBackupArchive.parseJson(
          '{"format":"other","schemaVersion":1}',
        ),
        throwsFormatException,
      );
    });
  });
}

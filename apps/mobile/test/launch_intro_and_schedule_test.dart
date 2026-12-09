import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/database/scripture_database.dart';
import 'package:qavah_mobile/core/theme/qavah_theme.dart';
import 'package:qavah_mobile/features/bible/data/bible_repository.dart';
import 'package:qavah_mobile/features/home/presentation/home_screen.dart';
import 'package:qavah_mobile/features/onboarding/presentation/qavah_intro_flow.dart';
import 'package:qavah_mobile/features/prayer/presentation/prayer_fasting_screen.dart';

void main() {
  late Directory tempDir;
  late ScriptureDatabase scriptureDb;
  late LocalSqliteBibleRepository bibleRepo;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('qavah_intro_test_');
    final gzBytes = await File('assets/db/qavah_scripture.db.gz').readAsBytes();
    final dbPath = '${tempDir.path}/qavah_scripture.db';
    await File(dbPath).writeAsBytes(gzip.decode(gzBytes));
    scriptureDb = ScriptureDatabase.openFile(dbPath);
    bibleRepo = LocalSqliteBibleRepository(scriptureDb);
  });

  tearDownAll(() async {
    scriptureDb.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  testWidgets(
    'Animated Qavah logo intro transitions through Meaning, App Overview, and 4 Permissions',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [showLaunchIntroProvider.overrideWithValue(true)],
          child: MaterialApp(
            theme: QavahTheme.light(),
            home: const QavahLaunchExperienceHost(
              child: Scaffold(body: Center(child: Text('MAIN_APP_READY'))),
            ),
          ),
        ),
      );

      // 1. Logo intro animates and reveals QAVAH wordmark
      await tester.pump(const Duration(milliseconds: 1200));
      expect(find.byKey(const Key('qavah_logo_intro')), findsOneWidget);
      expect(find.text('QAVAH'), findsOneWidget);
      expect(find.text('קָוָה · WAIT UPON THE LORD'), findsOneWidget);

      // Advance past logo intro into 3-step welcome walkthrough
      await tester.pump(const Duration(milliseconds: 1000));
      await tester.pumpAndSettle();

      // Slide 1: Meaning of Qavah
      expect(find.text('What Qavah means'), findsOneWidget);
      expect(find.textContaining('ISAIAH 40:31'), findsOneWidget);

      // Slide 2: What Qavah does
      await tester.tap(find.byKey(const Key('welcome_next_button')));
      await tester.pumpAndSettle();
      expect(find.text('A quiet spiritual rhythm'), findsOneWidget);
      expect(find.text('Offline KJV & Strong’s'), findsOneWidget);
      expect(find.text('Prayer & Fasting Rhythm'), findsOneWidget);

      // Slide 3: Notifications, Exact Alarms, Calendar & Contacts permissions
      await tester.tap(find.byKey(const Key('welcome_next_button')));
      await tester.pumpAndSettle();
      expect(find.text('Permissions setup'), findsOneWidget);
      expect(find.byKey(const Key('perm_tile_notifications')), findsOneWidget);
      expect(find.byKey(const Key('perm_tile_alarms')), findsOneWidget);
      expect(find.byKey(const Key('perm_tile_calendar')), findsOneWidget);
      expect(find.byKey(const Key('perm_tile_contacts')), findsOneWidget);

      // Complete welcome flow cleanly into main app
      await tester.tap(
        find.byKey(const Key('welcome_continue_without_button')),
      );
      await tester.pumpAndSettle();
      expect(find.text('MAIN_APP_READY'), findsOneWidget);
    },
  );

  testWidgets(
    'HomeScreen and PrayerFastingScreen surface prominent Schedule prayer & Schedule fast buttons',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final db = QavahDatabase(NativeDatabase.memory());

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            qavahDatabaseProvider.overrideWithValue(db),
            bibleRepositoryProvider.overrideWith((_) async => bibleRepo),
          ],
          child: MaterialApp(
            theme: QavahTheme.light(),
            home: const Scaffold(body: HomeScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final schedulePrayerBtn = find.byKey(
        const Key('home_schedule_prayer_btn'),
      );
      final scheduleFastBtn = find.byKey(const Key('home_schedule_fast_btn'));
      expect(schedulePrayerBtn, findsOneWidget);
      expect(scheduleFastBtn, findsOneWidget);

      await tester.ensureVisible(schedulePrayerBtn);
      await tester.pumpAndSettle();
      await tester.tap(schedulePrayerBtn);
      await tester.pumpAndSettle();
      expect(find.textContaining('prayer'), findsWidgets);

      // Dismiss modal sheet via barrier tap and inspect PrayerFastingScreen
      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            qavahDatabaseProvider.overrideWithValue(db),
            bibleRepositoryProvider.overrideWith((_) async => bibleRepo),
          ],
          child: MaterialApp(
            theme: QavahTheme.light(),
            home: const Scaffold(body: PrayerFastingScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('pf_schedule_prayer_btn')), findsOneWidget);
      expect(find.byKey(const Key('pf_schedule_fast_btn')), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      await tester.runAsync(db.close);
    },
  );
}

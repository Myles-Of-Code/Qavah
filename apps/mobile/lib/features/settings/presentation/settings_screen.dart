import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/app/native_providers.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/core/native/chime_audio_service.dart';
import 'package:qavah_mobile/core/native/device_calendar_service.dart';
import 'package:qavah_mobile/core/native/permission_service.dart';
import 'package:qavah_mobile/core/native/qavah_haptics.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_app_shell.dart';
import 'package:qavah_mobile/core/widgets/qavah_card.dart';
import 'package:qavah_mobile/core/widgets/qavah_list_group.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';
import 'package:qavah_mobile/core/widgets/qavah_segmented_tabs.dart';
import 'package:qavah_mobile/features/onboarding/presentation/qavah_intro_flow.dart';
import 'package:qavah_mobile/features/settings/presentation/legal_documents_sheet.dart';
import 'package:share_plus/share_plus.dart';

/// Functional Settings screen matching `settings/code.html`.
///
/// Every visible control is 100% wired to real persistence in Drift SQLite —
/// zero decorative toggles, zero fake languages, zero simulated translations.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _busy = false;

  Future<void> _exportJson() async {
    setState(() => _busy = true);
    try {
      final uid = ref.read(activeUserIdProvider);
      final version = ref.read(appVersionProvider).value ?? '1.0.0';
      final file = await ref
          .read(personalDataServiceProvider)
          .writeExportFile(userId: uid, appVersion: version);
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          subject: 'Qavah Personal Data Backup',
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Export failed: $e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _importJson() async {
    setState(() => _busy = true);
    try {
      final picked = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['json'],
      );
      if (picked == null || picked.path == null) return;
      final raw = await File(picked.path!).readAsString();
      final uid = ref.read(activeUserIdProvider);
      final restored = await ref
          .read(personalDataServiceProvider)
          .importFromJson(userId: uid, rawJson: raw);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Restored $restored records from backup.')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Import failed: $e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirmDeleteLocalData() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete local device data?'),
        content: const Text(
          'This removes all prayers, fasting plans, saved verses, calendar events, and local journal entries from this device. Export a backup first if you wish to keep a copy.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete local data'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(notificationServiceProvider).cancelAll();
    await ref.read(widgetSyncServiceProvider).clearSnapshot();
    await ref.read(qavahDatabaseProvider).clearAllLocalData();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Local device data, scheduled reminders, and widget snapshot cleared.',
          ),
        ),
      );
    }
  }

  Future<void> _confirmDeleteAccount() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete your Qavah account?'),
        content: const Text(
          'This permanently deletes your account, cancels all scheduled reminders, clears the home-screen widget, and erases Firestore and local device records. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            key: const Key('confirm_delete_account_button'),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete account'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() => _busy = true);
    try {
      await ref.read(notificationServiceProvider).cancelAll();
      await ref.read(widgetSyncServiceProvider).clearSnapshot();
      await ref.read(qavahDatabaseProvider).clearAllLocalData();
      final repo = ref.read(authRepositoryProvider);
      if (repo != null) {
        await repo.deleteAccount();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _toggleNotifications(bool enabled) async {
    final controller = ref.read(userSettingsControllerProvider);
    if (!enabled) {
      await controller.update(notificationsEnabled: false);
      await ref.read(notificationServiceProvider).cancelAll();
      return;
    }
    final perm = ref.read(permissionServiceProvider);
    final current = await perm.checkNotifications();
    if (current != QavahPermissionOutcome.granted && mounted) {
      final openSettings = current == QavahPermissionOutcome.permanentlyDenied;
      final allow = await QavahPermissionService.showRationaleSheet(
        context,
        icon: Icons.notifications_outlined,
        title: 'Enable spiritual reminders',
        message: 'Qavah schedules calm local Android notifications for your prayers, active fasting check-ins, and meditations.',
        allowLabel: 'Allow notifications',
        openSettingsInstead: openSettings,
      );
      if (!allow) return;
      if (openSettings) {
        await perm.openAndroidAppSettings();
        return;
      }
      final res = await perm.requestNotifications();
      if (res != QavahPermissionOutcome.granted) return;
    }
    await controller.update(notificationsEnabled: true);
    await ref.read(nativeSyncCoordinatorProvider).syncNotificationsAndWidget();
  }

  Future<void> _toggleBiometricLock(bool enabled) async {
    final controller = ref.read(userSettingsControllerProvider);
    final bio = ref.read(biometricLockServiceProvider);
    if (!enabled) {
      await controller.update(biometricJournalLock: false);
      ref.read(journalUnlockedProvider.notifier).unlock();
      return;
    }
    final available = await bio.isDeviceAuthAvailable();
    if (!available) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'No screen lock or biometrics configured on this Android device.',
            ),
          ),
        );
      }
      return;
    }
    final verified = await bio.authenticate(
      reason: 'Confirm biometrics to lock your Private Journal',
    );
    if (verified) {
      await controller.update(biometricJournalLock: true);
      ref.read(journalUnlockedProvider.notifier).unlock();
    }
  }

  Future<void> _toggleDeviceCalendarSync(bool enabled) async {
    final controller = ref.read(userSettingsControllerProvider);
    final uid = ref.read(activeUserIdProvider);
    final calService = ref.read(deviceCalendarServiceProvider);

    if (!enabled) {
      final choice = await showDialog<String>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Disable Android Calendar sync?'),
          content: const Text(
            'Choose what to do with Qavah events already synced to your Android Device Calendar.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop('cancel'),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop('keep'),
              child: const Text('Keep existing events'),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop('remove'),
              child: const Text('Remove Qavah events'),
            ),
          ],
        ),
      );
      if (choice == null || choice == 'cancel') return;
      await calService.disableSync(
        userId: uid,
        removeCreatedEvents: choice == 'remove',
      );
      await controller.update(deviceCalendarSyncEnabled: false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              choice == 'remove'
                  ? 'Calendar sync disabled and Qavah-created events removed.'
                  : 'Calendar sync disabled; existing events kept on device.',
            ),
          ),
        );
      }
      return;
    }

    final perm = ref.read(permissionServiceProvider);
    var status = await perm.checkCalendar();
    if (status != QavahPermissionOutcome.granted && mounted) {
      final openSettings = status == QavahPermissionOutcome.permanentlyDenied;
      final allow = await QavahPermissionService.showRationaleSheet(
        context,
        icon: Icons.calendar_month_outlined,
        title: 'Sync with Android Calendar',
        message: 'Qavah can place your personal spiritual calendar events and active fasting plans into a device calendar you choose without creating duplicates.',
        allowLabel: 'Allow calendar access',
        openSettingsInstead: openSettings,
      );
      if (!allow) return;
      if (openSettings) {
        await perm.openAndroidAppSettings();
        return;
      }
      status = await perm.requestCalendar();
      if (status != QavahPermissionOutcome.granted) return;
    }

    final calendars = await calService.listWritableCalendars();
    if (!mounted) return;
    if (calendars.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No writable Android device calendars found.'),
        ),
      );
      return;
    }

    final chosen = await showModalBottomSheet<AndroidCalendarInfo>(
      context: context,
      useSafeArea: true,
      builder: (ctx) {
        final colors = QavahColors.of(ctx);
        return Padding(
          padding: const EdgeInsets.all(QavahSpacing.gutterXl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Choose device calendar',
                style: QavahTypography.headlineMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterMd),
              for (final cal in calendars)
                ListTile(
                  title: Text(cal.name),
                  subtitle: Text(cal.accountName),
                  onTap: () => Navigator.of(ctx).pop(cal),
                ),
            ],
          ),
        );
      },
    );
    if (chosen == null) return;

    final events = ref.read(calendarEventsStreamProvider).value ?? const [];
    final fasts = ref.read(fastingPlansStreamProvider).value ?? const [];
    final syncedCount = await calService.syncToDeviceCalendar(
      userId: uid,
      calendarId: chosen.id,
      events: events,
      fastingPlans: fasts,
    );
    await controller.update(deviceCalendarSyncEnabled: true);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Synced $syncedCount items to ${chosen.name}.')),
      );
    }
  }

  Future<void> _toggleGoogleCalendarSync(bool enabled) async {
    final controller = ref.read(userSettingsControllerProvider);
    final uid = ref.read(activeUserIdProvider);
    final googleCal = ref.read(googleCalendarServiceProvider);

    if (!enabled) {
      final choice = await showDialog<String>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Disable Google Calendar sync?'),
          content: const Text(
            'Choose what to do with Qavah events already synced to your Google Calendar.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop('cancel'),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop('keep'),
              child: const Text('Keep existing events'),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop('remove'),
              child: const Text('Remove Qavah events'),
            ),
          ],
        ),
      );
      if (choice == null || choice == 'cancel') return;
      await googleCal.disableSync(
        userId: uid,
        removeCreatedEvents: choice == 'remove',
      );
      await controller.update(googleCalendarSyncEnabled: false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              choice == 'remove'
                  ? 'Google Calendar sync disabled and Qavah events removed.'
                  : 'Google Calendar sync disabled; existing events kept.',
            ),
          ),
        );
      }
      return;
    }

    final allow = await QavahPermissionService.showRationaleSheet(
      context,
      icon: Icons.event_repeat_outlined,
      title: 'Connect Google Calendar',
      message: 'Qavah requests incremental Google Calendar event permission only when you opt in. Your events and active fasts sync without duplicates.',
      allowLabel: 'Continue with Google',
    );
    if (!allow || !mounted) return;

    setState(() => _busy = true);
    try {
      final token = await googleCal.authorizeAndGetToken();
      if (token == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Google Calendar authorization was cancelled or unavailable.',
              ),
            ),
          );
        }
        return;
      }
      final events = ref.read(calendarEventsStreamProvider).value ?? const [];
      final fasts = ref.read(fastingPlansStreamProvider).value ?? const [];
      final synced = await googleCal.syncEventsAndFasts(
        userId: uid,
        accessToken: token,
        events: events,
        fastingPlans: fasts,
      );
      await controller.update(googleCalendarSyncEnabled: true);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Synced $synced items to your primary Google Calendar.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _showAttributionsModal() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) {
        final colors = QavahColors.of(ctx);
        return SingleChildScrollView(
          padding: const EdgeInsets.all(QavahSpacing.gutterXl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Content & font attributions',
                style: QavahTypography.headlineMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterMd),
              Text(
                'King James Version (1769)',
                style: QavahTypography.titleMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Public Domain Scripture text packaged from scrollmapper/bible_databases (MIT License). Stored offline in a verified read-only SQLite database.',
                style: QavahTypography.bodyMd.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterMd),
              Text(
                "Strong's Hebrew & Greek Lexicon",
                style: QavahTypography.titleMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Open Scriptures Strong\'s Hebrew & Greek Dictionaries, licensed under Creative Commons Attribution-ShareAlike (CC-BY-SA). Dictionary definitions are visually separated from Qavah editorial context notes.',
                style: QavahTypography.bodyMd.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterMd),
              Text(
                'Typography',
                style: QavahTypography.titleMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Inter, Newsreader, Noto Serif, Noto Serif Hebrew, and DM Serif Display are locally bundled under the SIL Open Font License 1.1.',
                style: QavahTypography.bodyMd.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterMd),
              Text(
                'Reminder Chime Audio',
                style: QavahTypography.titleMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Gentle Chime, Morning Bell, Soft Harp, and Quiet Bowl are original synthesized Qavah audio assets dedicated under CC0 1.0 Universal.',
                style: QavahTypography.bodyMd.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterLg),
              QavahPillButton(
                label: 'Close',
                expanded: true,
                onPressed: () => Navigator.of(ctx).pop(),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final themeMode = ref.watch(themeModeProvider);
    final settings = ref.watch(userSettingsProvider).value;
    final controller = ref.read(userSettingsControllerProvider);
    final version = ref.watch(appVersionProvider).value ?? '1.0.0';

    final fontSize = settings?.bibleFontSize ?? 20.0;
    final lineSpacing = settings?.bibleLineSpacing ?? 1.6;
    final showVerseNumbers = settings?.showVerseNumbers ?? true;
    final firstDayOfWeek = settings?.firstDayOfWeek ?? 1;
    final journalCloudSync = settings?.journalCloudSyncOptIn ?? false;
    final notificationsEnabled = settings?.notificationsEnabled ?? true;
    final hapticsEnabled = settings?.hapticsEnabled ?? true;
    final biometricJournalLock = settings?.biometricJournalLock ?? false;
    final deviceCalendarSync = settings?.deviceCalendarSyncEnabled ?? false;
    final googleCalendarSync = settings?.googleCalendarSyncEnabled ?? false;
    final aiMoodConsent = settings?.aiMoodConsentOptIn ?? false;

    final themeIndex = switch (themeMode) {
      ThemeMode.light => 0,
      ThemeMode.dark => 1,
      ThemeMode.system => 2,
    };

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            QavahContextualHeader(
              title: 'Settings',
              onBack: () => context.pop(),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  QavahSpacing.pageMargin,
                  QavahSpacing.gutterSm,
                  QavahSpacing.pageMargin,
                  QavahSpacing.gutterXl,
                ),
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: QavahSpacing.maxMobileContentWidth,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Appearance
                          Text(
                            'APPEARANCE',
                            style: QavahTypography.labelSm.copyWith(
                              color: colors.onSurfaceVariant,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: QavahSpacing.gutterSm),
                          QavahSegmentedTabs(
                            key: const Key('settings_theme_tabs'),
                            labels: const ['Light', 'Dark', 'System'],
                            selectedIndex: themeIndex,
                            onSelected: (index) {
                              final next = switch (index) {
                                1 => ThemeMode.dark,
                                2 => ThemeMode.system,
                                _ => ThemeMode.light,
                              };
                              unawaited(
                                ref
                                    .read(themeModeProvider.notifier)
                                    .setThemeMode(next),
                              );
                            },
                          ),

                          const SizedBox(height: QavahSpacing.gutterXl),

                          // Bible Reading Preferences
                          Text(
                            'BIBLE READING',
                            style: QavahTypography.labelSm.copyWith(
                              color: colors.onSurfaceVariant,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: QavahSpacing.gutterSm),
                          QavahCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        'Translation',
                                        style: QavahTypography.titleMd.copyWith(
                                          color: colors.onSurface,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      'KJV · Offline',
                                      style: QavahTypography.labelSm.copyWith(
                                        color: colors.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Verified King James Version (1769). Additional translations will be enabled once licensed.',
                                  style: QavahTypography.labelSm.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: QavahSpacing.gutterMd),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        'Scripture font size',
                                        style: QavahTypography.bodyMd.copyWith(
                                          color: colors.onSurface,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      '${fontSize.round()} pt',
                                      style: QavahTypography.tabular(
                                        QavahTypography.labelSm.copyWith(
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Slider(
                                  key: const Key('settings_font_size_slider'),
                                  value: fontSize.clamp(14.0, 28.0),
                                  min: 14,
                                  max: 28,
                                  divisions: 14,
                                  onChanged: (v) => unawaited(
                                    controller.update(bibleFontSize: v),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        'Line spacing',
                                        style: QavahTypography.bodyMd.copyWith(
                                          color: colors.onSurface,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      '${lineSpacing.toStringAsFixed(1)}×',
                                      style: QavahTypography.tabular(
                                        QavahTypography.labelSm.copyWith(
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Slider(
                                  key: const Key(
                                    'settings_line_spacing_slider',
                                  ),
                                  value: lineSpacing.clamp(1.2, 2.2),
                                  min: 1.2,
                                  max: 2.2,
                                  divisions: 10,
                                  onChanged: (v) => unawaited(
                                    controller.update(bibleLineSpacing: v),
                                  ),
                                ),
                                SwitchListTile(
                                  key: const Key(
                                    'settings_verse_numbers_switch',
                                  ),
                                  contentPadding: EdgeInsets.zero,
                                  title: Text(
                                    'Show verse numbers',
                                    style: QavahTypography.bodyMd.copyWith(
                                      color: colors.onSurface,
                                    ),
                                  ),
                                  value: showVerseNumbers,
                                  onChanged: (v) => unawaited(
                                    controller.update(showVerseNumbers: v),
                                  ),
                                ),
                                const SizedBox(height: QavahSpacing.gutterSm),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(
                                    QavahSpacing.gutterMd,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colors.surfaceContainer,
                                    borderRadius: BorderRadius.circular(
                                      QavahRadii.md,
                                    ),
                                    border: Border.all(
                                      color: colors.outlineVariant,
                                    ),
                                  ),
                                  child: Text(
                                    '${showVerseNumbers ? '31  ' : ''}But they that wait upon the LORD shall renew their strength.',
                                    style: QavahTypography.scriptureLg.copyWith(
                                      fontSize: fontSize,
                                      height: lineSpacing,
                                      color: colors.onSurface,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: QavahSpacing.gutterXl),

                          // Calendar
                          Text(
                            'CALENDAR',
                            style: QavahTypography.labelSm.copyWith(
                              color: colors.onSurfaceVariant,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: QavahSpacing.gutterSm),
                          QavahSegmentedTabs(
                            key: const Key('settings_first_day_tabs'),
                            labels: const ['Week starts Monday', 'Sunday'],
                            selectedIndex: firstDayOfWeek == 7 ? 1 : 0,
                            onSelected: (index) => unawaited(
                              controller.update(
                                firstDayOfWeek: index == 1 ? 7 : 1,
                              ),
                            ),
                          ),
                          const SizedBox(height: QavahSpacing.gutterSm),
                          QavahListGroup(
                            children: [
                              SwitchListTile(
                                key: const Key(
                                  'settings_device_calendar_sync_switch',
                                ),
                                title: Text(
                                  'Android Device Calendar sync',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  'Sync Qavah events and active fasts into an Android calendar without duplicates',
                                  style: QavahTypography.bodyMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                value: deviceCalendarSync,
                                onChanged: (v) =>
                                    unawaited(_toggleDeviceCalendarSync(v)),
                              ),
                              SwitchListTile(
                                key: const Key(
                                  'settings_google_calendar_sync_switch',
                                ),
                                title: Text(
                                  'Google Calendar sync',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  'Incremental OAuth sync of Qavah events and fasts to your Google Calendar',
                                  style: QavahTypography.bodyMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                value: googleCalendarSync,
                                onChanged: _busy
                                    ? null
                                    : (v) => unawaited(
                                        _toggleGoogleCalendarSync(v),
                                      ),
                              ),
                            ],
                          ),

                          const SizedBox(height: QavahSpacing.gutterXl),

                          // Notifications & Device Capabilities
                          Text(
                            'NOTIFICATIONS & DEVICE',
                            style: QavahTypography.labelSm.copyWith(
                              color: colors.onSurfaceVariant,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: QavahSpacing.gutterSm),
                          QavahListGroup(
                            children: [
                              SwitchListTile(
                                key: const Key('settings_notifications_switch'),
                                title: Text(
                                  'Prayer & fasting reminders',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  'Local Android alarms with bundled CC0 chimes',
                                  style: QavahTypography.bodyMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                value: notificationsEnabled,
                                onChanged: (v) =>
                                    unawaited(_toggleNotifications(v)),
                              ),
                              ListTile(
                                leading: Icon(
                                  Icons.music_note_outlined,
                                  color: colors.onSurface,
                                ),
                                title: Text(
                                  'Preview reminder chimes',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                subtitle: Wrap(
                                  spacing: QavahSpacing.gutterXs,
                                  runSpacing: QavahSpacing.gutterXs,
                                  children: [
                                    for (final c
                                        in QavahChimeCatalog.chimes.where(
                                          (x) => !x.isSilent,
                                        ))
                                      ActionChip(
                                        label: Text(
                                          c.label,
                                          style: QavahTypography.labelSm,
                                        ),
                                        onPressed: () {
                                          unawaited(
                                            QavahHaptics.selection(
                                              enabled: hapticsEnabled,
                                            ),
                                          );
                                          unawaited(
                                            ref
                                                .read(chimeAudioServiceProvider)
                                                .preview(c.key),
                                          );
                                        },
                                      ),
                                  ],
                                ),
                              ),
                              SwitchListTile(
                                key: const Key('settings_haptics_switch'),
                                title: Text(
                                  'Haptic feedback',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  'Subtle tactile confirmation on completions and bookmarks',
                                  style: QavahTypography.bodyMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                value: hapticsEnabled,
                                onChanged: (v) {
                                  unawaited(
                                    controller.update(hapticsEnabled: v),
                                  );
                                  if (v) {
                                    unawaited(
                                      QavahHaptics.confirm(enabled: true),
                                    );
                                  }
                                },
                              ),
                              SwitchListTile(
                                key: const Key(
                                  'settings_biometric_lock_switch',
                                ),
                                title: Text(
                                  'Lock Private Journal with biometrics',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  'Requires fingerprint, face, or device PIN; auto-locks when leaving Qavah',
                                  style: QavahTypography.bodyMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                value: biometricJournalLock,
                                onChanged: (v) =>
                                    unawaited(_toggleBiometricLock(v)),
                              ),
                            ],
                          ),

                          const SizedBox(height: QavahSpacing.gutterXl),

                          // Privacy & Data
                          Text(
                            'PRIVACY & DATA',
                            style: QavahTypography.labelSm.copyWith(
                              color: colors.onSurfaceVariant,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: QavahSpacing.gutterSm),
                          QavahListGroup(
                            children: [
                              SwitchListTile(
                                key: const Key(
                                  'settings_journal_cloud_sync_switch',
                                ),
                                title: Text(
                                  'Private journal cloud backup',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  'Off by default (stored locally on this device only). Turn on to sync reflections to your private Firestore space.',
                                  style: QavahTypography.bodyMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                value: journalCloudSync,
                                onChanged: (v) => unawaited(
                                  controller.update(journalCloudSyncOptIn: v),
                                ),
                              ),
                              SwitchListTile(
                                key: const Key(
                                  'settings_ai_mood_consent_switch',
                                ),
                                title: Text(
                                  'AI pastoral reflections (Mood & Word)',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  'Off by default. Sends only mood label and 1–10 intensity (never journal text or identity); Bible text always stays verified offline KJV.',
                                  style: QavahTypography.bodyMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                value: aiMoodConsent,
                                onChanged: (v) => unawaited(
                                  controller.update(aiMoodConsentOptIn: v),
                                ),
                              ),
                              ListTile(
                                enabled: !_busy,
                                leading: Icon(
                                  Icons.file_upload_outlined,
                                  color: colors.onSurface,
                                ),
                                title: Text(
                                  'Export personal data (JSON)',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                onTap: () => unawaited(_exportJson()),
                              ),
                              ListTile(
                                enabled: !_busy,
                                leading: Icon(
                                  Icons.file_download_outlined,
                                  color: colors.onSurface,
                                ),
                                title: Text(
                                  'Import / restore backup (JSON)',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                onTap: () => unawaited(_importJson()),
                              ),
                              ListTile(
                                enabled: !_busy,
                                leading: Icon(
                                  Icons.cleaning_services_outlined,
                                  color: colors.onSurface,
                                ),
                                title: Text(
                                  'Delete local device data',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                onTap: () =>
                                    unawaited(_confirmDeleteLocalData()),
                              ),
                              ListTile(
                                key: const Key('settings_delete_account_tile'),
                                enabled: !_busy,
                                leading: Icon(
                                  Icons.delete_forever_outlined,
                                  color: colors.onSurface,
                                ),
                                title: Text(
                                  'Delete account',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  'Permanently erase account and synced records',
                                  style: QavahTypography.bodyMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                onTap: () => unawaited(_confirmDeleteAccount()),
                              ),
                            ],
                          ),

                          const SizedBox(height: QavahSpacing.gutterXl),

                          // About & Attributions
                          Text(
                            'ABOUT',
                            style: QavahTypography.labelSm.copyWith(
                              color: colors.onSurfaceVariant,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: QavahSpacing.gutterSm),
                          QavahListGroup(
                            children: [
                              ListTile(
                                leading: Icon(
                                  Icons.verified_outlined,
                                  color: colors.onSurface,
                                ),
                                title: Text(
                                  'Content & font attributions',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  'KJV 1769 (MIT/PD), Strong\'s (CC-BY-SA), SIL OFL 1.1',
                                  style: QavahTypography.bodyMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                trailing: Icon(
                                  Icons.chevron_right,
                                  color: colors.onSurfaceVariant,
                                ),
                                onTap: _showAttributionsModal,
                              ),
                              ListTile(
                                key: const Key('settings_privacy_policy_tile'),
                                leading: Icon(
                                  Icons.privacy_tip_outlined,
                                  color: colors.onSurface,
                                ),
                                title: Text(
                                  'Privacy Policy',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  'How Qavah protects your spiritual privacy',
                                  style: QavahTypography.bodyMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                trailing: Icon(
                                  Icons.chevron_right,
                                  color: colors.onSurfaceVariant,
                                ),
                                onTap: () => unawaited(
                                  showQavahLegalDocumentSheet(
                                    context,
                                    QavahLegalDocumentType.privacyPolicy,
                                  ),
                                ),
                              ),
                              ListTile(
                                key: const Key('settings_terms_tile'),
                                leading: Icon(
                                  Icons.gavel_outlined,
                                  color: colors.onSurface,
                                ),
                                title: Text(
                                  'Terms of Service',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  'Community conduct, licensing & disclaimers',
                                  style: QavahTypography.bodyMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                trailing: Icon(
                                  Icons.chevron_right,
                                  color: colors.onSurfaceVariant,
                                ),
                                onTap: () => unawaited(
                                  showQavahLegalDocumentSheet(
                                    context,
                                    QavahLegalDocumentType.termsOfService,
                                  ),
                                ),
                              ),
                              ListTile(
                                key: const Key('settings_support_tile'),
                                leading: Icon(
                                  Icons.help_outline,
                                  color: colors.onSurface,
                                ),
                                title: Text(
                                  'Support & Data Deletion',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  'Account erasure steps & troubleshooting',
                                  style: QavahTypography.bodyMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                trailing: Icon(
                                  Icons.chevron_right,
                                  color: colors.onSurfaceVariant,
                                ),
                                onTap: () => unawaited(
                                  showQavahLegalDocumentSheet(
                                    context,
                                    QavahLegalDocumentType.supportAndDeletion,
                                  ),
                                ),
                              ),
                              ListTile(
                                key: const Key('settings_replay_intro_tile'),
                                leading: Icon(
                                  Icons.auto_awesome_outlined,
                                  color: colors.onSurface,
                                ),
                                title: Text(
                                  'Replay Qavah intro & permissions',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  'Logo animation, meaning of Qavah & device permissions',
                                  style: QavahTypography.bodyMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                trailing: Icon(
                                  Icons.chevron_right,
                                  color: colors.onSurfaceVariant,
                                ),
                                onTap: () => ref
                                    .read(introReplayNonceProvider.notifier)
                                    .replay(),
                              ),
                              ListTile(
                                leading: Icon(
                                  Icons.info_outline,
                                  color: colors.onSurface,
                                ),
                                title: Text(
                                  'App version',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                trailing: Text(
                                  version,
                                  style: QavahTypography.tabular(
                                    QavahTypography.labelSm.copyWith(
                                      color: colors.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

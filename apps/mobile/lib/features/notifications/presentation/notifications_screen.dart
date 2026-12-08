import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/app/native_providers.dart';
import 'package:qavah_mobile/app/router.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/native/chime_audio_service.dart';
import 'package:qavah_mobile/core/native/permission_service.dart';
import 'package:qavah_mobile/core/native/qavah_haptics.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_app_shell.dart';
import 'package:qavah_mobile/core/widgets/qavah_card.dart';
import 'package:qavah_mobile/core/widgets/qavah_chip.dart';
import 'package:qavah_mobile/core/widgets/qavah_list_group.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';
import 'package:qavah_mobile/core/widgets/qavah_state_views.dart';

/// Production Notifications screen matching `notifications/code.html`.
///
/// Surfaces live scheduled Android reminders from Drift `ScheduledReminders`,
/// recent prayer completions, permission/exact-alarm status, and a real test
/// notification trigger.
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  String _filter = 'all'; // all | prayer | fasting | meditation
  bool _markedAllRead = false;
  QavahPermissionOutcome _notifPermission = QavahPermissionOutcome.granted;
  bool _exactAlarmsAllowed = true;

  @override
  void initState() {
    super.initState();
    unawaited(_refreshPermissionStatus());
  }

  Future<void> _refreshPermissionStatus() async {
    final perm = ref.read(permissionServiceProvider);
    final status = await perm.checkNotifications();
    final exact = await perm.isExactAlarmAllowed();
    if (!mounted) return;
    setState(() {
      _notifPermission = status;
      _exactAlarmsAllowed = exact;
    });
  }

  Future<void> _requestNotificationPermission() async {
    final perm = ref.read(permissionServiceProvider);
    final openSettings =
        _notifPermission == QavahPermissionOutcome.permanentlyDenied;
    final proceed = await QavahPermissionService.showRationaleSheet(
      context,
      icon: Icons.notifications_outlined,
      title: 'Enable gentle reminders',
      message: 'Qavah only notifies you for the prayers, fasting check-ins, and Scripture meditations you explicitly schedule.',
      allowLabel: 'Allow notifications',
      openSettingsInstead: openSettings,
    );
    if (!proceed || !mounted) return;

    if (openSettings) {
      await perm.openAndroidAppSettings();
    } else {
      await perm.requestNotifications();
    }
    await _refreshPermissionStatus();
    await ref.read(nativeSyncCoordinatorProvider).syncNotificationsAndWidget();
  }

  Future<void> _sendTestNotification() async {
    final haptics = ref.read(hapticsEnabledProvider);
    unawaited(QavahHaptics.light(enabled: haptics));
    if (_notifPermission != QavahPermissionOutcome.granted) {
      await _requestNotificationPermission();
      if (_notifPermission != QavahPermissionOutcome.granted) return;
    }
    await ref.read(notificationServiceProvider).sendTestNotification();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Test reminder dispatched with Gentle Chime.'),
        ),
      );
    }
  }

  String _formatTrigger(int epochMs) {
    final dt = DateTime.fromMillisecondsSinceEpoch(epochMs).toLocal();
    final now = DateTime.now();
    final todayIso = PrayerScheduleEngine.formatDateIso(now);
    final dtIso = PrayerScheduleEngine.formatDateIso(dt);
    final time = PrayerScheduleEngine.formatMinutesOfDay(
      dt.hour * 60 + dt.minute,
    );
    return dtIso == todayIso ? 'Today · $time' : '$dtIso · $time';
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final reminders =
        ref.watch(scheduledRemindersStreamProvider).value ??
        const <ScheduledReminder>[];
    final prayers = ref.watch(prayersStreamProvider).value ?? const <Prayer>[];
    final fasts =
        ref.watch(fastingPlansStreamProvider).value ?? const <FastingPlan>[];
    final meditations =
        ref.watch(meditationsStreamProvider).value ?? const <Meditation>[];
    final completions =
        ref.watch(prayerCompletionsStreamProvider).value ??
        const <PrayerCompletion>[];

    final prayerById = {for (final p in prayers) p.id: p};
    final fastById = {for (final f in fasts) f.id: f};
    final medById = {for (final m in meditations) m.id: m};

    final filteredReminders = reminders.where((r) {
      if (_filter == 'all') return true;
      return r.sourceType == _filter;
    }).toList();

    final recentCompletions = (_filter == 'all' || _filter == 'prayer')
        ? completions.take(5).toList()
        : const <PrayerCompletion>[];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            QavahContextualHeader(
              title: 'Notifications',
              onBack: () => context.pop(),
              trailing: [
                QavahChip(
                  label: _markedAllRead ? 'All read' : 'Mark all read',
                  selected: _markedAllRead,
                  onTap: () {
                    unawaited(
                      QavahHaptics.selection(
                        enabled: ref.read(hapticsEnabledProvider),
                      ),
                    );
                    setState(() => _markedAllRead = true);
                  },
                ),
              ],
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
                          // Filter Chips
                          Wrap(
                            spacing: QavahSpacing.gutterXs,
                            runSpacing: QavahSpacing.gutterXs,
                            children: [
                              QavahChip(
                                label: 'All',
                                selected: _filter == 'all',
                                onTap: () => setState(() => _filter = 'all'),
                              ),
                              QavahChip(
                                label: 'Prayers',
                                selected: _filter == 'prayer',
                                onTap: () => setState(() => _filter = 'prayer'),
                              ),
                              QavahChip(
                                label: 'Fasting',
                                selected: _filter == 'fasting',
                                onTap: () =>
                                    setState(() => _filter = 'fasting'),
                              ),
                              QavahChip(
                                label: 'Meditations',
                                selected: _filter == 'meditation',
                                onTap: () =>
                                    setState(() => _filter = 'meditation'),
                              ),
                            ],
                          ),

                          const SizedBox(height: QavahSpacing.gutterMd),

                          // Permission / Exact Alarm Guidance Banners (only when needed)
                          if (_notifPermission !=
                              QavahPermissionOutcome.granted) ...[
                            QavahCard(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Android notifications paused',
                                    style: QavahTypography.titleMd.copyWith(
                                      color: colors.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: QavahSpacing.gutterXs),
                                  Text(
                                    'Grant notification access so your scheduled prayers, fasts, and meditations ring on time.',
                                    style: QavahTypography.bodyMd.copyWith(
                                      color: colors.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: QavahSpacing.gutterMd),
                                  QavahPillButton(
                                    label: 'Enable reminders',
                                    icon: Icons.notifications_active_outlined,
                                    compact: true,
                                    onPressed: () => unawaited(
                                      _requestNotificationPermission(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: QavahSpacing.gutterMd),
                          ] else if (!_exactAlarmsAllowed) ...[
                            QavahCard(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Exact alarms are off in Android Settings — reminders may arrive a few minutes late.',
                                      style: QavahTypography.labelSm.copyWith(
                                        color: colors.onSurfaceVariant,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: QavahSpacing.gutterSm),
                                  QavahPillButton(
                                    label: 'Allow exact',
                                    variant: QavahPillButtonVariant.secondary,
                                    compact: true,
                                    onPressed: () => unawaited(
                                      ref
                                          .read(permissionServiceProvider)
                                          .openExactAlarmSettings(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: QavahSpacing.gutterMd),
                          ],

                          // Upcoming Scheduled Reminders
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'UPCOMING SCHEDULED',
                                  style: QavahTypography.labelSm.copyWith(
                                    color: colors.onSurfaceVariant,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                              ),
                              QavahPillButton(
                                key: const Key('send_test_notification_button'),
                                label: 'Test chime',
                                icon: Icons.volume_up_outlined,
                                variant: QavahPillButtonVariant.secondary,
                                compact: true,
                                onPressed: () =>
                                    unawaited(_sendTestNotification()),
                              ),
                            ],
                          ),
                          const SizedBox(height: QavahSpacing.gutterSm),

                          if (filteredReminders.isEmpty)
                            QavahEmptyState(
                              icon: Icons.notifications_none,
                              title: 'No upcoming reminders scheduled',
                              message: 'Enable a reminder on any prayer watch, fasting plan, or Scripture meditation and it will appear here.',
                              actionLabel: 'Manage prayers',
                              onAction: () => context.go(QavahRoutes.prayer),
                            )
                          else
                            QavahListGroup(
                              children: [
                                for (final rem in filteredReminders.take(20))
                                  _ReminderRow(
                                    reminder: rem,
                                    title: switch (rem.sourceType) {
                                      'prayer' =>
                                        prayerById[rem.sourceId]?.title ??
                                            'Prayer reminder',
                                      'fasting' =>
                                        fastById[rem.sourceId]?.title ??
                                            'Fasting check-in',
                                      'meditation' =>
                                        'Meditate: ${medById[rem.sourceId]?.scriptureRef ?? 'Scripture'}',
                                      _ => 'Qavah reminder',
                                    },
                                    subtitle:
                                        '${_formatTrigger(rem.nextTriggerEpochMs)} · ${QavahChimeCatalog.byKey(rem.soundKey).label}',
                                    dimmed: _markedAllRead,
                                    onTap: () {
                                      final route =
                                          rem.sourceType == 'meditation'
                                          ? QavahRoutes.bible
                                          : QavahRoutes.prayer;
                                      context.go(route);
                                    },
                                  ),
                              ],
                            ),

                          if (recentCompletions.isNotEmpty) ...[
                            const SizedBox(height: QavahSpacing.gutterXl),
                            Text(
                              'EARLIER',
                              style: QavahTypography.labelSm.copyWith(
                                color: colors.onSurfaceVariant,
                                letterSpacing: 0.8,
                              ),
                            ),
                            const SizedBox(height: QavahSpacing.gutterSm),
                            QavahListGroup(
                              children: [
                                for (final comp in recentCompletions)
                                  ListTile(
                                    leading: Icon(
                                      Icons.check_circle_outline,
                                      color: colors.onSurfaceVariant,
                                    ),
                                    title: Text(
                                      '${prayerById[comp.prayerId]?.title ?? 'Prayer'} completed',
                                      style: QavahTypography.titleMd.copyWith(
                                        color: colors.onSurface,
                                      ),
                                    ),
                                    subtitle: Text(
                                      comp.dateIso,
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

class _ReminderRow extends StatelessWidget {
  const _ReminderRow({
    required this.reminder,
    required this.title,
    required this.subtitle,
    required this.dimmed,
    required this.onTap,
  });

  final ScheduledReminder reminder;
  final String title;
  final String subtitle;
  final bool dimmed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final icon = switch (reminder.sourceType) {
      'fasting' => Icons.hourglass_bottom_outlined,
      'meditation' => Icons.spa_outlined,
      _ => Icons.self_improvement_outlined,
    };

    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: dimmed ? colors.surfaceContainerHigh : colors.primary,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 18,
          color: dimmed ? colors.onSurface : colors.onPrimary,
        ),
      ),
      title: Text(
        title,
        style: QavahTypography.titleMd.copyWith(color: colors.onSurface),
      ),
      subtitle: Text(
        subtitle,
        style: QavahTypography.tabular(
          QavahTypography.labelSm.copyWith(color: colors.onSurfaceVariant),
        ),
      ),
      trailing: Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
    );
  }
}

import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/app/native_providers.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/app/router.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_app_shell.dart';
import 'package:qavah_mobile/core/widgets/qavah_card.dart';
import 'package:qavah_mobile/core/widgets/qavah_list_group.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';
import 'package:share_plus/share_plus.dart';

/// Profile screen matching `profile/code.html` — monochrome initials avatar
/// (no avatar photo upload), live calculated age from DOB, real 3-metric
/// Spiritual Rhythm summary, JSON Export/Import, and Sign Out.
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  bool _busy = false;

  String _initials(String name, String? email) {
    final source = name.trim().isNotEmpty ? name.trim() : (email ?? 'Q');
    final parts = source
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'Q';
    if (parts.length == 1) {
      return parts.first
          .substring(0, parts.first.length >= 2 ? 2 : 1)
          .toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  int? _calculateAge(String? dobIso) {
    final dob = PrayerScheduleEngine.parseDateIso(dobIso);
    if (dob == null) return null;
    final now = DateTime.now();
    var age = now.year - dob.year;
    if (now.month < dob.month ||
        (now.month == dob.month && now.day < dob.day)) {
      age--;
    }
    return age >= 0 ? age : null;
  }

  int _computePrayerStreak(List<PrayerCompletion> completions) {
    if (completions.isEmpty) return 0;
    final completedDays = completions.map((c) => c.dateIso).toSet();
    final now = DateTime.now();
    var cursor = DateTime(now.year, now.month, now.day);
    final todayIso = PrayerScheduleEngine.formatDateIso(cursor);
    if (!completedDays.contains(todayIso)) {
      cursor = cursor.subtract(const Duration(days: 1));
    }
    var streak = 0;
    while (completedDays.contains(PrayerScheduleEngine.formatDateIso(cursor))) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  String _activeFastMetric(List<FastingPlan> plans) {
    final todayIso = PrayerScheduleEngine.formatDateIso(DateTime.now());
    final active = plans
        .where(
          (p) =>
              todayIso.compareTo(p.startDateIso) >= 0 &&
              todayIso.compareTo(p.endDateIso) <= 0,
        )
        .firstOrNull;
    if (active == null) return '—';
    final start = PrayerScheduleEngine.parseDateIso(active.startDateIso);
    final end = PrayerScheduleEngine.parseDateIso(active.endDateIso);
    final today = PrayerScheduleEngine.parseDateIso(todayIso);
    if (start == null || end == null || today == null) return '—';
    final total = (end.difference(start).inDays + 1).clamp(1, 3650);
    final current = (today.difference(start).inDays + 1).clamp(1, total);
    return '$current/$total';
  }

  Future<void> _openEditProfileSheet(
    String currentName,
    String? currentDobIso,
  ) async {
    final nameCtrl = TextEditingController(text: currentName);
    DateTime? selectedDob = currentDobIso != null && currentDobIso.isNotEmpty
        ? PrayerScheduleEngine.parseDateIso(currentDobIso)
        : null;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (sheetCtx, setSheetState) {
            final colors = QavahColors.of(sheetCtx);
            final bottomInset = MediaQuery.viewInsetsOf(sheetCtx).bottom;
            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                QavahSpacing.gutterXl,
                QavahSpacing.gutterLg,
                QavahSpacing.gutterXl,
                QavahSpacing.gutterXl + bottomInset,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Edit profile',
                    style: QavahTypography.headlineMd.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: QavahSpacing.gutterMd),
                  TextField(
                    controller: nameCtrl,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Display name',
                    ),
                  ),
                  const SizedBox(height: QavahSpacing.gutterMd),
                  Wrap(
                    spacing: QavahSpacing.gutterSm,
                    runSpacing: QavahSpacing.gutterSm,
                    children: [
                      QavahPillButton(
                        label: selectedDob == null
                            ? 'Set date of birth'
                            : 'DOB: ${PrayerScheduleEngine.formatDateIso(selectedDob!)}',
                        icon: Icons.cake_outlined,
                        variant: QavahPillButtonVariant.secondary,
                        compact: true,
                        onPressed: () async {
                          final now = DateTime.now();
                          final picked = await showDatePicker(
                            context: sheetCtx,
                            initialDate:
                                selectedDob ??
                                DateTime(now.year - 25, now.month, now.day),
                            firstDate: DateTime(1920, 1, 1),
                            lastDate: now,
                          );
                          if (picked != null) {
                            setSheetState(() => selectedDob = picked);
                          }
                        },
                      ),
                      if (selectedDob != null)
                        TextButton(
                          onPressed: () =>
                              setSheetState(() => selectedDob = null),
                          child: const Text('Clear DOB'),
                        ),
                    ],
                  ),
                  const SizedBox(height: QavahSpacing.gutterLg),
                  QavahPillButton(
                    label: 'Save changes',
                    expanded: true,
                    onPressed: () async {
                      final db = ref.read(qavahDatabaseProvider);
                      final uid = ref.read(activeUserIdProvider);
                      final authUser = ref.read(authUserProvider).value;
                      final now = DateTime.now().toUtc().millisecondsSinceEpoch;
                      final dobIso = selectedDob == null
                          ? null
                          : PrayerScheduleEngine.formatDateIso(selectedDob!);
                      await db
                          .into(db.userProfiles)
                          .insertOnConflictUpdate(
                            UserProfilesCompanion(
                              id: Value(uid),
                              userId: Value(uid),
                              createdAt: Value(now),
                              updatedAt: Value(now),
                              displayName: Value(nameCtrl.text.trim()),
                              email: Value(authUser?.email ?? ''),
                              dateOfBirthIso: Value(dobIso),
                              deletedAt: const Value(null),
                            ),
                          );
                      if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    nameCtrl.dispose();
  }

  Future<void> _exportData() async {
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

  Future<void> _importData() async {
    setState(() => _busy = true);
    try {
      final picked = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['json'],
      );
      if (picked == null || picked.path == null) return;
      final rawJson = await File(picked.path!).readAsString();
      final uid = ref.read(activeUserIdProvider);
      final count = await ref
          .read(personalDataServiceProvider)
          .importFromJson(userId: uid, rawJson: rawJson);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Restored $count records from backup.')),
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

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final authUser = ref.watch(authUserProvider).value;
    final profileRow = ref.watch(userProfileRowProvider).value;
    final completions =
        ref.watch(prayerCompletionsStreamProvider).value ??
        const <PrayerCompletion>[];
    final fasts =
        ref.watch(fastingPlansStreamProvider).value ?? const <FastingPlan>[];
    final saved =
        ref.watch(savedScripturesStreamProvider).value ??
        const <SavedScripture>[];
    final journals =
        ref.watch(journalEntriesStreamProvider('')).value ??
        const <JournalEntry>[];

    final displayName = (profileRow?.displayName.isNotEmpty ?? false)
        ? profileRow!.displayName
        : (authUser?.displayName?.isNotEmpty ?? false)
        ? authUser!.displayName!
        : 'Qavah Member';
    final email = authUser?.email ?? profileRow?.email ?? '';
    final age = _calculateAge(profileRow?.dateOfBirthIso);

    final streak = _computePrayerStreak(completions);
    final fastMetric = _activeFastMetric(fasts);
    final savedTotal = saved.length + journals.length;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            QavahContextualHeader(
              title: 'Profile',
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
                          // Identity Card (initials avatar, no photo upload)
                          QavahCard(
                            child: Row(
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: colors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    _initials(displayName, email),
                                    style: QavahTypography.headlineMd.copyWith(
                                      color: colors.onPrimary,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: QavahSpacing.gutterMd),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        displayName,
                                        style: QavahTypography.headlineMd
                                            .copyWith(color: colors.onSurface),
                                      ),
                                      if (email.isNotEmpty)
                                        Text(
                                          email,
                                          style: QavahTypography.bodyMd
                                              .copyWith(
                                                color: colors.onSurfaceVariant,
                                              ),
                                        ),
                                      if (age != null)
                                        Text(
                                          'Age $age',
                                          style: QavahTypography.tabular(
                                            QavahTypography.labelSm.copyWith(
                                              color: colors.onSurfaceVariant,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                QavahPillButton(
                                  label: 'Edit',
                                  variant: QavahPillButtonVariant.secondary,
                                  compact: true,
                                  onPressed: () => unawaited(
                                    _openEditProfileSheet(
                                      displayName == 'Qavah Member'
                                          ? ''
                                          : displayName,
                                      profileRow?.dateOfBirthIso,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: QavahSpacing.gutterLg),

                          // Spiritual Rhythm 3-Metric Summary
                          Text(
                            'SPIRITUAL RHYTHM',
                            style: QavahTypography.labelSm.copyWith(
                              color: colors.onSurfaceVariant,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: QavahSpacing.gutterSm),
                          Row(
                            children: [
                              Expanded(
                                child: _MetricTile(
                                  value: '$streak',
                                  label: 'Day streak',
                                ),
                              ),
                              const SizedBox(width: QavahSpacing.gutterSm),
                              Expanded(
                                child: _MetricTile(
                                  value: fastMetric,
                                  label: 'Fast day',
                                ),
                              ),
                              const SizedBox(width: QavahSpacing.gutterSm),
                              Expanded(
                                child: _MetricTile(
                                  value: '$savedTotal',
                                  label: 'Saved items',
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: QavahSpacing.gutterXl),

                          // Personal Data & Portability
                          Text(
                            'DATA PORTABILITY',
                            style: QavahTypography.labelSm.copyWith(
                              color: colors.onSurfaceVariant,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: QavahSpacing.gutterSm),
                          QavahListGroup(
                            children: [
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
                                subtitle: Text(
                                  'Prayers, fasts, saved verses, and private reflections',
                                  style: QavahTypography.bodyMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                onTap: () => unawaited(_exportData()),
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
                                subtitle: Text(
                                  'Merge a verified Qavah JSON backup safely',
                                  style: QavahTypography.bodyMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                onTap: () => unawaited(_importData()),
                              ),
                            ],
                          ),

                          const SizedBox(height: QavahSpacing.gutterXl),

                          // Account Actions
                          QavahListGroup(
                            children: [
                              ListTile(
                                leading: Icon(
                                  Icons.tune,
                                  color: colors.onSurface,
                                ),
                                title: Text(
                                  'Settings & preferences',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                trailing: Icon(
                                  Icons.chevron_right,
                                  color: colors.onSurfaceVariant,
                                ),
                                onTap: () => context.push(QavahRoutes.settings),
                              ),
                              ListTile(
                                key: const Key('profile_sign_out_button'),
                                leading: Icon(
                                  Icons.logout,
                                  color: colors.onSurface,
                                ),
                                title: Text(
                                  'Sign out',
                                  style: QavahTypography.titleMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                                onTap: () async {
                                  unawaited(
                                    ref
                                        .read(widgetSyncServiceProvider)
                                        .clearSnapshot(),
                                  );
                                  unawaited(
                                    ref
                                        .read(notificationServiceProvider)
                                        .cancelAll(),
                                  );
                                  final repo = ref.read(authRepositoryProvider);
                                  if (repo != null) {
                                    await repo.signOut();
                                  }
                                },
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

class _MetricTile extends StatelessWidget {
  const _MetricTile({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return QavahCard(
      padding: const EdgeInsets.symmetric(
        vertical: QavahSpacing.gutterMd,
        horizontal: QavahSpacing.gutterSm,
      ),
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: QavahTypography.tabular(
                QavahTypography.headlineMd.copyWith(color: colors.onSurface),
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: QavahTypography.labelSm.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

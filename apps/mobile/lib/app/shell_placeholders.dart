import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_app_shell.dart';
import 'package:qavah_mobile/core/widgets/qavah_card.dart';
import 'package:qavah_mobile/core/widgets/qavah_chip.dart';
import 'package:qavah_mobile/core/widgets/qavah_list_group.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';
import 'package:qavah_mobile/core/widgets/qavah_segmented_tabs.dart';
import 'package:qavah_mobile/core/widgets/qavah_state_views.dart';

/// Shared responsive body wrapper applying `20px` page margins, `440px` max
/// mobile column width, and `96px` bottom clearance for the floating nav pill.
class QavahPageScroll extends StatelessWidget {
  const QavahPageScroll({
    super.key,
    required this.children,
    this.includeBottomNavClearance = true,
  });

  final List<Widget> children;
  final bool includeBottomNavClearance;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        QavahSpacing.pageMargin,
        QavahSpacing.gutterSm,
        QavahSpacing.pageMargin,
        includeBottomNavClearance
            ? QavahSpacing.bottomNavClearance
            : QavahSpacing.gutterXl,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: QavahSpacing.maxMobileContentWidth,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ),
    );
  }
}

/// Phase 3 Home shell placeholder — calm empty state with zero fake progress.
class HomeFoundationScreen extends StatelessWidget {
  const HomeFoundationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return QavahPageScroll(
      children: [
        Text(
          'Wait upon the Lord',
          style: QavahTypography.headlineLgMobile.copyWith(
            color: colors.onSurface,
          ),
        ),
        const SizedBox(height: QavahSpacing.gutterXs),
        Text(
          'Your personal rhythm starts empty — add prayers, fasts, and Scripture when you are ready.',
          style: QavahTypography.bodyMd.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: QavahSpacing.gutterXl),
        QavahCard(
          onTap: () => context.push('/mood'),
          semanticLabel: 'Open Mood and Word check-in',
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mood & Word',
                      style: QavahTypography.labelSm.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: QavahSpacing.gutterXs),
                    Text(
                      'How is your heart today?',
                      style: QavahTypography.titleMd.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
            ],
          ),
        ),
        const SizedBox(height: QavahSpacing.gutterXl),
        const QavahEmptyState(
          icon: Icons.self_improvement_outlined,
          title: 'No prayers scheduled yet',
          message: 'Phase 4 will bring your live Scripture of the Day (KJV), daily prayer watches, and active fasting plans here.',
        ),
      ],
    );
  }
}

/// Phase 3 Bible shell placeholder showcasing `Reader | Saved` segmented tabs
/// and verified bundled `Newsreader` + `NotoSerifHebrew` typography.
class BibleFoundationScreen extends StatefulWidget {
  const BibleFoundationScreen({super.key});

  @override
  State<BibleFoundationScreen> createState() => _BibleFoundationScreenState();
}

class _BibleFoundationScreenState extends State<BibleFoundationScreen> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return QavahPageScroll(
      children: [
        QavahSegmentedTabs(
          labels: const ['Reader', 'Saved (0)'],
          selectedIndex: _tabIndex,
          onSelected: (index) => setState(() => _tabIndex = index),
        ),
        const SizedBox(height: QavahSpacing.gutterLg),
        if (_tabIndex == 0) ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  'Scripture',
                  style: QavahTypography.headlineLgMobile.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
              const SizedBox(width: QavahSpacing.gutterSm),
              const QavahChip(label: 'KJV', selected: true),
            ],
          ),
          const SizedBox(height: QavahSpacing.gutterLg),
          const QavahEmptyState(
            icon: Icons.menu_book_outlined,
            title: 'KJV Bible & Strong’s Concordance',
            message: 'Full 66-book KJV text, offline search, and verified Strong’s Concordance integration arrive in Phase 4.',
          ),
        ] else
          const QavahEmptyState(
            icon: Icons.bookmark_border,
            title: 'No saved Scripture yet',
            message: 'Bookmarks, highlights, verse notes, and scheduled meditations will appear here.',
          ),
      ],
    );
  }
}

/// Phase 3 Prayer & Fasting shell placeholder with 3-segment navigation.
class PrayerFoundationScreen extends StatefulWidget {
  const PrayerFoundationScreen({super.key});

  @override
  State<PrayerFoundationScreen> createState() => _PrayerFoundationScreenState();
}

class _PrayerFoundationScreenState extends State<PrayerFoundationScreen> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return QavahPageScroll(
      children: [
        QavahSegmentedTabs(
          labels: const ['Prayer', 'Fasting', 'Prayer Circle'],
          selectedIndex: _tabIndex,
          onSelected: (index) {
            if (index == 2) {
              context.push('/prayer/circle');
              return;
            }
            setState(() => _tabIndex = index);
          },
        ),
        const SizedBox(height: QavahSpacing.gutterXl),
        if (_tabIndex == 0)
          const QavahEmptyState(
            icon: Icons.notifications_none,
            title: 'No prayer watches scheduled',
            message: 'Add a quiet prayer rhythm when you are ready. Full prayer sessions, recurrence rules, and unified reminders arrive in Phases 4–5.',
          )
        else
          const QavahEmptyState(
            icon: Icons.hourglass_empty,
            title: 'No active fasting plans',
            message: 'Create and track fasting plans with daily Scripture focuses and gentle reminders in Phase 4.',
          ),
      ],
    );
  }
}

/// Phase 3 Calendar & Private Journal shell placeholder.
class JournalFoundationScreen extends StatelessWidget {
  const JournalFoundationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return QavahPageScroll(
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: QavahSpacing.gutterSm,
          runSpacing: QavahSpacing.gutterSm,
          children: [
            Text(
              'Private journal',
              style: QavahTypography.headlineLgMobile.copyWith(
                color: colors.onSurface,
              ),
            ),
            const QavahChip(label: 'Private · Local', icon: Icons.lock_outline),
          ],
        ),
        const SizedBox(height: QavahSpacing.gutterXl),
        const QavahEmptyState(
          icon: Icons.edit_note_outlined,
          title: 'Your journal is private and empty',
          message: 'Personal reflections stay private by default on your device. Calendar planning and private journal editing arrive in Phase 4.',
        ),
      ],
    );
  }
}

/// Contextual secondary foundation screen (Prayer Circle, Mood, Notifications).
class ContextualFoundationScreen extends StatelessWidget {
  const ContextualFoundationScreen({
    super.key,
    required this.title,
    required this.icon,
    required this.emptyTitle,
    required this.emptyMessage,
  });

  final String title;
  final IconData icon;
  final String emptyTitle;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            QavahContextualHeader(
              title: title,
              onBack: () =>
                  context.canPop() ? context.pop() : context.go('/home'),
            ),
            Expanded(
              child: QavahPageScroll(
                includeBottomNavClearance: false,
                children: [
                  const SizedBox(height: QavahSpacing.gutterLg),
                  QavahEmptyState(
                    icon: icon,
                    title: emptyTitle,
                    message: emptyMessage,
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

/// Profile foundation screen wired to live Firebase Auth identity & dynamic version.
class ProfileFoundationScreen extends ConsumerWidget {
  const ProfileFoundationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = QavahColors.of(context);
    final user = ref.watch(authUserProvider).value;
    final repo = ref.watch(authRepositoryProvider);
    final initials = _initialsFor(user?.displayName, user?.email);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            QavahContextualHeader(
              title: 'Profile',
              onBack: () =>
                  context.canPop() ? context.pop() : context.go('/home'),
              trailing: [
                QavahIconPillButton(
                  icon: Icons.tune,
                  semanticLabel: 'Open settings',
                  size: 40,
                  onPressed: () => context.push('/settings'),
                ),
              ],
            ),
            Expanded(
              child: QavahPageScroll(
                includeBottomNavClearance: false,
                children: [
                  const SizedBox(height: QavahSpacing.gutterSm),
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
                            initials,
                            style: QavahTypography.headlineMd.copyWith(
                              color: colors.onPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: QavahSpacing.gutterLg),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user?.displayName?.isNotEmpty == true
                                    ? user!.displayName!
                                    : 'Qavah Member',
                                style: QavahTypography.headlineMd.copyWith(
                                  color: colors.onSurface,
                                ),
                              ),
                              const SizedBox(height: QavahSpacing.gutterXs),
                              Text(
                                user?.email ?? 'Signed in',
                                style: QavahTypography.bodyMd.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: QavahSpacing.gutterXl),
                  if (repo != null)
                    QavahPillButton(
                      key: const Key('profile_sign_out_button'),
                      label: 'Sign out',
                      variant: QavahPillButtonVariant.secondary,
                      expanded: true,
                      onPressed: repo.signOut,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _initialsFor(String? name, String? email) {
    final trimmed = name?.trim() ?? '';
    if (trimmed.isNotEmpty) {
      final parts = trimmed.split(RegExp(r'\s+'));
      if (parts.length >= 2) {
        return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
      }
      return parts.first[0].toUpperCase();
    }
    if (email != null && email.isNotEmpty) {
      return email[0].toUpperCase();
    }
    return 'Q';
  }
}

/// Settings foundation screen wired to live Drift-persisted Appearance control
/// and dynamic `package_info_plus` app version.
class SettingsFoundationScreen extends ConsumerWidget {
  const SettingsFoundationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = QavahColors.of(context);
    final themeMode = ref.watch(themeModeProvider);
    final versionAsync = ref.watch(appVersionProvider);
    final selectedThemeIdx = switch (themeMode) {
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
              onBack: () =>
                  context.canPop() ? context.pop() : context.go('/home'),
            ),
            Expanded(
              child: QavahPageScroll(
                includeBottomNavClearance: false,
                children: [
                  const SizedBox(height: QavahSpacing.gutterSm),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: QavahSpacing.gutterXs,
                      bottom: QavahSpacing.gutterSm,
                    ),
                    child: Text(
                      'Appearance',
                      style: QavahTypography.labelSm.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  QavahSegmentedTabs(
                    key: const Key('settings_theme_tabs'),
                    labels: const ['Light', 'Dark', 'System'],
                    selectedIndex: selectedThemeIdx,
                    onSelected: (idx) {
                      final next = switch (idx) {
                        1 => ThemeMode.dark,
                        2 => ThemeMode.system,
                        _ => ThemeMode.light,
                      };
                      ref.read(themeModeProvider.notifier).setThemeMode(next);
                    },
                  ),
                  const SizedBox(height: QavahSpacing.gutterXl),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: QavahSpacing.gutterXs,
                      bottom: QavahSpacing.gutterSm,
                    ),
                    child: Text(
                      'Application',
                      style: QavahTypography.labelSm.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  QavahListGroup(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: QavahSpacing.gutterLg,
                          vertical: QavahSpacing.gutterMd,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Default translation',
                                style: QavahTypography.titleMd.copyWith(
                                  color: colors.onSurface,
                                ),
                              ),
                            ),
                            const SizedBox(width: QavahSpacing.gutterSm),
                            Text(
                              'KJV',
                              style: QavahTypography.labelSm.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: QavahSpacing.gutterLg,
                          vertical: QavahSpacing.gutterMd,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Version',
                                style: QavahTypography.titleMd.copyWith(
                                  color: colors.onSurface,
                                ),
                              ),
                            ),
                            const SizedBox(width: QavahSpacing.gutterSm),
                            Text(
                              versionAsync.when(
                                data: (v) => v,
                                loading: () => '...',
                                error: (_, _) => '1.0.0',
                              ),
                              style: QavahTypography.tabular(
                                QavahTypography.labelSm.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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

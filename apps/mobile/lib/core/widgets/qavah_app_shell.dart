import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';
import 'package:qavah_mobile/widgets/qavah_logo_mark.dart';

/// Shared top app bar matching `home`, `bible_strong_s`, `prayer_fasting`,
/// and `calendar_journal` HTML headers.
class QavahShellHeader extends StatelessWidget {
  const QavahShellHeader({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onOpenNotifications,
    required this.onOpenProfile,
    required this.onOpenSettings,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenNotifications;
  final VoidCallback onOpenProfile;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: QavahSpacing.maxMobileContentWidth,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            QavahSpacing.pageMargin,
            QavahSpacing.gutterLg,
            QavahSpacing.pageMargin,
            QavahSpacing.gutterSm,
          ),
          child: Row(
            children: [
              const QavahLogoMark(size: 36, iconSize: 20, borderRadius: 12),
              const SizedBox(width: QavahSpacing.gutterSm),
              Expanded(
                child: Text(
                  'Qavah',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: QavahTypography.headlineMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
              QavahIconPillButton(
                key: const Key('shell_theme_toggle'),
                icon: isDarkMode
                    ? Icons.light_mode_outlined
                    : Icons.dark_mode_outlined,
                semanticLabel: isDarkMode
                    ? 'Switch to light mode'
                    : 'Switch to dark mode',
                onPressed: onToggleTheme,
              ),
              const SizedBox(width: QavahSpacing.gutterXs),
              QavahIconPillButton(
                key: const Key('shell_notifications_button'),
                icon: Icons.notifications_outlined,
                semanticLabel: 'Open notifications',
                onPressed: onOpenNotifications,
              ),
              const SizedBox(width: QavahSpacing.gutterXs),
              QavahIconPillButton(
                key: const Key('shell_profile_button'),
                icon: Icons.person_outline,
                semanticLabel: 'Open profile',
                onPressed: onOpenProfile,
              ),
              const SizedBox(width: QavahSpacing.gutterXs),
              QavahIconPillButton(
                key: const Key('shell_settings_button'),
                icon: Icons.tune,
                semanticLabel: 'Open settings',
                onPressed: onOpenSettings,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Contextual secondary-screen header matching `prayer_circle`, `mood_word`,
/// `notifications`, `profile`, and `settings` HTML headers.
class QavahContextualHeader extends StatelessWidget {
  const QavahContextualHeader({
    super.key,
    required this.title,
    required this.onBack,
    this.trailing = const <Widget>[],
  });

  final String title;
  final VoidCallback onBack;
  final List<Widget> trailing;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: QavahSpacing.maxMobileContentWidth,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            QavahSpacing.pageMargin,
            QavahSpacing.gutterLg,
            QavahSpacing.pageMargin,
            QavahSpacing.gutterSm,
          ),
          child: Row(
            children: [
              QavahIconPillButton(
                key: const Key('contextual_back_button'),
                icon: Icons.arrow_back,
                semanticLabel: 'Go back',
                size: 40,
                onPressed: onBack,
              ),
              const SizedBox(width: QavahSpacing.gutterSm),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: QavahTypography.headlineMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
              ...trailing,
            ],
          ),
        ),
      ),
    );
  }
}

/// Floating 4-tab monochrome bottom navigation pill (`Home | Bible | Prayer | Journal`)
/// matching the supplied UX designs with narrow-screen `FittedBox` safety.
class QavahFloatingBottomNav extends StatelessWidget {
  const QavahFloatingBottomNav({
    super.key,
    required this.currentIndex,
    required this.onSelectTab,
  });

  final int currentIndex;
  final ValueChanged<int> onSelectTab;

  static const List<_NavTabItem> _items = [
    _NavTabItem(
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
    ),
    _NavTabItem(
      label: 'Bible',
      icon: Icons.menu_book_outlined,
      activeIcon: Icons.menu_book,
    ),
    _NavTabItem(
      label: 'Prayer',
      icon: Icons.self_improvement_outlined,
      activeIcon: Icons.self_improvement,
    ),
    _NavTabItem(
      label: 'Journal',
      icon: Icons.calendar_month_outlined,
      activeIcon: Icons.calendar_month,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          QavahSpacing.gutterLg,
          0,
          QavahSpacing.gutterLg,
          QavahSpacing.gutterLg,
        ),
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 358),
            child: Container(
              padding: const EdgeInsets.all(QavahSpacing.gutterXs),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(QavahRadii.full),
                border: Border.all(color: colors.outlineVariant),
                boxShadow: [
                  BoxShadow(
                    color: colors.primary.withValues(alpha: 0.08),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  for (var i = 0; i < _items.length; i++)
                    Expanded(
                      child: _NavTabButton(
                        item: _items[i],
                        selected: i == currentIndex,
                        onTap: () => onSelectTab(i),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavTabItem {
  const _NavTabItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
}

class _NavTabButton extends StatelessWidget {
  const _NavTabButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final _NavTabItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final fg = selected ? colors.onPrimary : colors.onSurfaceVariant;

    return Semantics(
      selected: selected,
      button: true,
      label: '${item.label} tab',
      child: GestureDetector(
        key: Key('nav_tab_${item.label.toLowerCase()}'),
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: QavahMotion.stateChange,
          curve: QavahMotion.stateChangeCurve,
          padding: const EdgeInsets.symmetric(
            vertical: QavahSpacing.gutterSm,
            horizontal: QavahSpacing.gutterXs,
          ),
          decoration: BoxDecoration(
            color: selected ? colors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(QavahRadii.full),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  selected ? item.activeIcon : item.icon,
                  size: 18,
                  color: fg,
                ),
                const SizedBox(height: 2),
                Text(
                  item.label,
                  maxLines: 1,
                  style: QavahTypography.labelSm.copyWith(color: fg),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

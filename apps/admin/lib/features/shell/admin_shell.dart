import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';

import '../../app/admin_providers.dart';
import '../../core/firebase/admin_firebase.dart';
import '../../core/theme/admin_theme.dart';
import '../../core/widgets/qavah_admin_logo_mark.dart';

class _AdminNavItem {
  const _AdminNavItem({
    required this.route,
    required this.label,
    required this.icon,
    this.adminOnly = false,
  });

  final String route;
  final String label;
  final IconData icon;
  final bool adminOnly;
}

const _allNavItems = <_AdminNavItem>[
  _AdminNavItem(
    route: '/dashboard',
    label: 'Dashboard',
    icon: Icons.dashboard_outlined,
  ),
  _AdminNavItem(
    route: '/users',
    label: 'Users',
    icon: Icons.people_outline,
    adminOnly: true,
  ),
  _AdminNavItem(
    route: '/moderation',
    label: 'Moderation',
    icon: Icons.shield_outlined,
  ),
  _AdminNavItem(
    route: '/content',
    label: 'Curated Content',
    icon: Icons.menu_book_outlined,
  ),
  _AdminNavItem(
    route: '/audit-logs',
    label: 'Audit Logs',
    icon: Icons.receipt_long_outlined,
    adminOnly: true,
  ),
];

/// Responsive Monochrome Editorial desktop/tablet shell for the Admin Panel.
class AdminShell extends ConsumerWidget {
  const AdminShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(currentAdminSessionProvider);
    final role = session.role;
    final theme = Theme.of(context);
    final themeMode = ref.watch(adminThemeModeProvider);
    final visibleNav = _allNavItems
        .where((item) => !item.adminOnly || role == AdminRole.admin)
        .toList();

    final selectedIndex = visibleNav.indexWhere(
      (item) => location.startsWith(item.route),
    );
    final safeIndex = selectedIndex >= 0 ? selectedIndex : 0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 900;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: theme.scaffoldBackgroundColor,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Divider(height: 1, color: theme.colorScheme.outline),
            ),
            title: Row(
              children: [
                const QavahAdminLogoMark(
                  size: 32,
                  iconSize: 18,
                  borderRadius: 9,
                ),
                const SizedBox(width: 10),
                Text('Qavah', style: theme.textTheme.headlineMedium),
                const SizedBox(width: 10),
                const AdminMonochromeBadge(label: 'ADMIN'),
                const SizedBox(width: 8),
                const AdminMonochromeBadge(
                  label: AdminFirebaseBootstrap.useEmulator
                      ? 'EMULATOR'
                      : AdminFirebaseBootstrap.environmentName,
                ),
              ],
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Center(
                  child: AdminMonochromeBadge(
                    label: role.label,
                    inverted: role == AdminRole.admin,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Toggle monochrome light/dark theme',
                onPressed: () =>
                    ref.read(adminThemeModeProvider.notifier).toggle(),
                icon: Icon(
                  themeMode == ThemeMode.dark
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                ),
              ),
              TextButton.icon(
                key: const Key('admin_sign_out_button'),
                onPressed: () async {
                  await ref.read(adminAuthServiceProvider).signOut();
                  if (context.mounted) {
                    context.go('/login');
                  }
                },
                icon: const Icon(Icons.logout, size: 18),
                label: const Text('Sign out'),
              ),
              const SizedBox(width: 12),
            ],
          ),
          drawer: isWide
              ? null
              : Drawer(
                  child: SafeArea(
                    child: ListView(
                      padding: const EdgeInsets.all(12),
                      children: [
                        for (final item in visibleNav)
                          ListTile(
                            selected: location.startsWith(item.route),
                            leading: Icon(item.icon),
                            title: Text(item.label),
                            onTap: () {
                              Navigator.of(context).pop();
                              context.go(item.route);
                            },
                          ),
                      ],
                    ),
                  ),
                ),
          body: Row(
            children: [
              if (isWide) ...[
                NavigationRail(
                  extended: constraints.maxWidth >= 1180,
                  backgroundColor: theme.scaffoldBackgroundColor,
                  selectedIndex: safeIndex,
                  onDestinationSelected: (idx) =>
                      context.go(visibleNav[idx].route),
                  destinations: [
                    for (final item in visibleNav)
                      NavigationRailDestination(
                        icon: Icon(item.icon),
                        selectedIcon: Icon(item.icon),
                        label: Text(item.label),
                      ),
                  ],
                ),
                VerticalDivider(width: 1, color: theme.colorScheme.outline),
              ],
              Expanded(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1240),
                    child: child,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

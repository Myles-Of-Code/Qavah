import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/admin_providers.dart';
import '../../core/theme/admin_theme.dart';

class UnauthorizedScreen extends ConsumerWidget {
  const UnauthorizedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final session = ref.watch(currentAdminSessionProvider);

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: AdminPanelCard(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AdminMonochromeBadge(
                    label: 'ACCESS DENIED',
                    inverted: true,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Administrator or Moderator role required',
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    session.message ?? 'Your account does not hold a server-verified Firebase Auth custom claim for the Qavah Admin Panel.',
                    style: theme.textTheme.bodyMedium,
                  ),
                  if (session.email != null && session.email!.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      'Signed-in account: ${session.email}',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                  const SizedBox(height: 24),
                  FilledButton(
                    key: const Key('unauthorized_return_login'),
                    onPressed: () async {
                      await ref.read(adminAuthServiceProvider).signOut();
                      if (context.mounted) {
                        context.go('/login');
                      }
                    },
                    child: const Text('Return to Sign In'),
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

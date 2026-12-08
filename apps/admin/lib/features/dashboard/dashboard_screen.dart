import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';

import '../../app/admin_providers.dart';
import '../../core/theme/admin_theme.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  AdminDashboardMetrics? _metrics;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final metrics = await ref
          .read(adminRepositoryProvider)
          .getDashboardMetrics();
      if (mounted) {
        setState(() {
          _metrics = metrics;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Unable to load dashboard metrics: $e';
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final session = ref.watch(currentAdminSessionProvider);
    final metrics = _metrics;

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Overview', style: theme.textTheme.displaySmall),
                  const SizedBox(height: 4),
                  Text(
                    'Signed in as ${session.displayName ?? session.email ?? session.uid} (${session.role.label})',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            OutlinedButton.icon(
              key: const Key('dashboard_refresh_button'),
              onPressed: _loading ? null : _load,
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('Refresh'),
            ),
          ],
        ),
        const SizedBox(height: 20),
        if (_error != null) ...[
          AdminPanelCard(
            child: Text(_error!, style: theme.textTheme.bodyMedium),
          ),
          const SizedBox(height: 16),
        ],
        if (_loading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (metrics != null) ...[
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _MetricCard(
                key: const Key('metric_users'),
                label: 'Registered Accounts',
                value: metrics.usersCount,
                subtitle: 'Safe account metadata only',
              ),
              _MetricCard(
                key: const Key('metric_circles'),
                label: 'Prayer Circles',
                value: metrics.activeCirclesCount,
                subtitle: 'Private & public communities',
              ),
              _MetricCard(
                key: const Key('metric_reports'),
                label: 'Open Reports',
                value: metrics.openReportsCount,
                subtitle: 'Awaiting moderator review',
                emphasize: metrics.openReportsCount > 0,
              ),
              _MetricCard(
                key: const Key('metric_curated'),
                label: 'Curated Entries',
                value: metrics.curatedItemsCount,
                subtitle: 'KJV references & themes',
              ),
              _MetricCard(
                key: const Key('metric_audits'),
                label: 'Audit Log Entries',
                value: metrics.recentAuditCount,
                subtitle: 'Immutable server trail',
              ),
            ],
          ),
          const SizedBox(height: 24),
          AdminPanelCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Privacy & Governance Guarantees',
                      style: theme.textTheme.titleLarge,
                    ),
                    Text(
                      'Updated ${DateFormat('yyyy-MM-dd HH:mm').format(metrics.generatedAt.toLocal())}',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const _GuaranteeRow(
                  title: 'Zero Private Spiritual Data Access',
                  detail: 'Firestore Security Rules and admin APIs strictly block reading users/{uid}/journal_entries, mood_entries, prayers, and fasting_days — even for admin claims.',
                ),
                const Divider(height: 24),
                const _GuaranteeRow(
                  title: 'Immutable KJV 1769 Scripture Text',
                  detail: 'Curated collections store canonical KJV references and devotional framing only; verse text is verified and immutable.',
                ),
                const Divider(height: 24),
                const _GuaranteeRow(
                  title: 'Mandatory Audited Mutations',
                  detail: 'Every user status update, role change, moderation resolution, and curated content edit writes an immutable server-side audit_logs document.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              OutlinedButton.icon(
                onPressed: () => context.go('/moderation'),
                icon: const Icon(Icons.shield_outlined, size: 18),
                label: const Text('Review Moderation Queue'),
              ),
              OutlinedButton.icon(
                onPressed: () => context.go('/content'),
                icon: const Icon(Icons.menu_book_outlined, size: 18),
                label: const Text('Manage Curated Content'),
              ),
              if (session.role.canManageUsers)
                OutlinedButton.icon(
                  onPressed: () => context.go('/users'),
                  icon: const Icon(Icons.people_outline, size: 18),
                  label: const Text('Open User Directory'),
                ),
              if (session.role.canViewAuditLogs)
                OutlinedButton.icon(
                  onPressed: () => context.go('/audit-logs'),
                  icon: const Icon(Icons.receipt_long_outlined, size: 18),
                  label: const Text('Inspect Audit Logs'),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    super.key,
    required this.label,
    required this.value,
    required this.subtitle,
    this.emphasize = false,
  });

  final String label;
  final int value;
  final String subtitle;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: 224,
      child: AdminPanelCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    label.toUpperCase(),
                    style: theme.textTheme.bodySmall?.copyWith(
                      letterSpacing: 0.7,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (emphasize)
                  const AdminMonochromeBadge(label: 'ACTION', inverted: true),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '$value',
              style: QavahAdminTheme.tabularNumeric(context, fontSize: 32),
            ),
            const SizedBox(height: 6),
            Text(subtitle, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _GuaranteeRow extends StatelessWidget {
  const _GuaranteeRow({required this.title, required this.detail});

  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.verified_user_outlined, size: 18),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleMedium),
              const SizedBox(height: 2),
              Text(detail, style: theme.textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}

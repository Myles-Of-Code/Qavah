import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';

import '../../app/admin_providers.dart';
import '../../core/theme/admin_theme.dart';

class AuditLogsScreen extends ConsumerStatefulWidget {
  const AuditLogsScreen({super.key});

  @override
  ConsumerState<AuditLogsScreen> createState() => _AuditLogsScreenState();
}

class _AuditLogsScreenState extends ConsumerState<AuditLogsScreen> {
  String _selectedAction = 'all';
  List<AuditLogEntry> _logs = const [];
  bool _loading = true;
  String? _error;

  static const _actionFilters = <String>[
    'all',
    'user.suspend',
    'user.unsuspend',
    'user.set_role',
    'moderation.hide_request',
    'moderation.dismiss_report',
    'curated.upsert',
    'curated.delete',
  ];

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
      final list = await ref
          .read(adminRepositoryProvider)
          .listAuditLogs(
            action: _selectedAction == 'all' ? null : _selectedAction,
          );
      if (mounted) {
        setState(() {
          _logs = list;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Unable to load audit logs: $e';
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Immutable Audit Logs',
                    style: theme.textTheme.displaySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Server-written governance ledger. Append-only; clients cannot modify or delete entries.',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            OutlinedButton.icon(
              onPressed: _loading ? null : _load,
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('Refresh'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final action in _actionFilters)
              ChoiceChip(
                key: Key('audit_filter_$action'),
                label: Text(action),
                selected: _selectedAction == action,
                onSelected: (_) {
                  setState(() => _selectedAction = action);
                  _load();
                },
              ),
          ],
        ),
        const SizedBox(height: 16),
        if (_error != null) ...[
          AdminPanelCard(child: Text(_error!)),
          const SizedBox(height: 12),
        ],
        if (_loading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_logs.isEmpty)
          AdminPanelCard(
            child: Text(
              'No audit log entries recorded for this filter.',
              style: theme.textTheme.bodyMedium,
            ),
          )
        else
          AdminPanelCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (var i = 0; i < _logs.length; i++) ...[
                  if (i > 0)
                    Divider(height: 1, color: theme.colorScheme.outline),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: [
                                  AdminMonochromeBadge(
                                    label: _logs[i].action,
                                    inverted: true,
                                  ),
                                  AdminMonochromeBadge(
                                    label: _logs[i].actorRole.label,
                                  ),
                                  AdminMonochromeBadge(
                                    label:
                                        '${_logs[i].targetType}:${_logs[i].targetId}',
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              DateFormat('yyyy-MM-dd HH:mm:ss')
                                  .format(_logs[i].timestamp.toLocal()),
                              style: QavahAdminTheme.tabularNumeric(
                                context,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _logs[i].reason,
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Actor UID: ${_logs[i].actorUid} · Log ID: ${_logs[i].logId}',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';

import '../../app/admin_providers.dart';
import '../../core/theme/admin_theme.dart';

class ModerationScreen extends ConsumerStatefulWidget {
  const ModerationScreen({super.key});

  @override
  ConsumerState<ModerationScreen> createState() => _ModerationScreenState();
}

class _ModerationScreenState extends ConsumerState<ModerationScreen> {
  String _statusFilter = 'open';
  List<CommunityReportItem> _reports = const [];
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
      final list = await ref
          .read(adminRepositoryProvider)
          .listReports(status: _statusFilter == 'all' ? null : _statusFilter);
      if (mounted) {
        setState(() {
          _reports = list;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Unable to load moderation queue: $e';
          _loading = false;
        });
      }
    }
  }

  Future<void> _resolve(CommunityReportItem report, String action) async {
    final note = await showDialog<String>(
      context: context,
      builder: (_) => _ModerationDecisionDialog(action: action),
    );
    if (note == null) return;

    try {
      await ref
          .read(adminRepositoryProvider)
          .resolveReport(
            reportId: report.reportId,
            action: action,
            reason: note,
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              action == 'hide_request'
                  ? 'Request hidden and report resolved.'
                  : 'Report dismissed.',
            ),
          ),
        );
      }
      await _load();
    } catch (e) {
      if (mounted) {
        setState(() => _error = 'Failed to resolve report: $e');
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
                  Text('Moderation Queue', style: theme.textTheme.displaySmall),
                  const SizedBox(height: 4),
                  Text(
                    'Review reported Prayer Circle requests. Anonymous author identities remain strictly shielded.',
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
          children: [
            for (final filter in const ['open', 'resolved', 'dismissed', 'all'])
              ChoiceChip(
                key: Key('moderation_filter_$filter'),
                label: Text(filter.toUpperCase()),
                selected: _statusFilter == filter,
                onSelected: (_) {
                  setState(() => _statusFilter = filter);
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
        else if (_reports.isEmpty)
          AdminPanelCard(
            child: Text(
              'No $_statusFilter community reports right now.',
              style: theme.textTheme.bodyMedium,
            ),
          )
        else
          for (final report in _reports) ...[
            AdminPanelCard(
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
                              label: report.status,
                              inverted: report.isOpen,
                            ),
                            if (report.isAnonymousRequest)
                              const AdminMonochromeBadge(
                                label: 'ANONYMOUS AUTHOR',
                              ),
                            if (report.requestHidden)
                              const AdminMonochromeBadge(label: 'HIDDEN'),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        report.createdAt == null
                            ? '—'
                            : DateFormat('yyyy-MM-dd HH:mm')
                                  .format(report.createdAt!.toLocal()),
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Report Reason: ${report.reason}',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: theme.colorScheme.outline),
                    ),
                    child: Text(
                      report.requestExcerpt.isEmpty
                          ? '(Request body unavailable)'
                          : report.requestExcerpt,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Report ID: ${report.reportId} · Circle: ${report.circleId} · Request: ${report.requestId}',
                    style: theme.textTheme.bodySmall,
                  ),
                  if (report.resolutionNote != null &&
                      report.resolutionNote!.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      'Resolution (${report.resolutionAction ?? 'resolved'}): ${report.resolutionNote}',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                  if (report.isOpen) ...[
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      children: [
                        FilledButton.icon(
                          key: Key('moderation_hide_${report.reportId}'),
                          onPressed: () => _resolve(report, 'hide_request'),
                          icon: const Icon(
                            Icons.visibility_off_outlined,
                            size: 18,
                          ),
                          label: const Text('Hide Request & Resolve'),
                        ),
                        OutlinedButton.icon(
                          key: Key('moderation_dismiss_${report.reportId}'),
                          onPressed: () => _resolve(report, 'dismiss'),
                          icon: const Icon(Icons.check_outlined, size: 18),
                          label: const Text('Dismiss Report'),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
      ],
    );
  }
}

class _ModerationDecisionDialog extends StatefulWidget {
  const _ModerationDecisionDialog({required this.action});

  final String action;

  @override
  State<_ModerationDecisionDialog> createState() =>
      _ModerationDecisionDialogState();
}

class _ModerationDecisionDialogState extends State<_ModerationDecisionDialog> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isHide = widget.action == 'hide_request';
    return AlertDialog(
      title: Text(
        isHide
            ? 'Hide Prayer Request & Resolve Report'
            : 'Dismiss Community Report',
      ),
      content: Form(
        key: _formKey,
        child: SizedBox(
          width: 440,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                isHide
                    ? 'This marks the reported request hidden from circle members and writes an immutable entry to audit_logs.'
                    : 'This closes the report without hiding the request and writes an immutable entry to audit_logs.',
              ),
              const SizedBox(height: 14),
              TextFormField(
                key: const Key('moderation_reason_input'),
                controller: _controller,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Mandatory moderation note',
                  hintText: 'Explain the moderation decision...',
                ),
                validator: CuratedContentValidator.validateAuditReason,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const Key('moderation_confirm_button'),
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.of(context).pop(_controller.text.trim());
            }
          },
          child: Text(isHide ? 'Hide & Resolve' : 'Dismiss'),
        ),
      ],
    );
  }
}

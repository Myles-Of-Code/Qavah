import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';

import '../../app/admin_providers.dart';
import '../../core/theme/admin_theme.dart';

class UsersScreen extends ConsumerStatefulWidget {
  const UsersScreen({super.key});

  @override
  ConsumerState<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends ConsumerState<UsersScreen> {
  final _searchController = TextEditingController();
  List<AdminUserSummary> _users = const [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final list = await ref
          .read(adminRepositoryProvider)
          .listUsers(query: _searchController.text.trim());
      if (mounted) {
        setState(() {
          _users = list;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Unable to load users: $e';
          _loading = false;
        });
      }
    }
  }

  Future<void> _toggleSuspend(AdminUserSummary user) async {
    final nextSuspended = !user.isSuspended;
    final reason = await showDialog<String>(
      context: context,
      builder: (_) => _AuditReasonDialog(
        title: nextSuspended ? 'Suspend Account' : 'Restore Account',
        description: nextSuspended
            ? 'Suspending ${user.email.isNotEmpty ? user.email : user.uid} disables Firebase Auth sign-in and revokes active tokens. This action is recorded in audit_logs.'
            : 'Restoring ${user.email.isNotEmpty ? user.email : user.uid} re-enables Firebase Auth sign-in. This action is recorded in audit_logs.',
        confirmLabel: nextSuspended ? 'Suspend Account' : 'Restore Account',
      ),
    );
    if (reason == null) return;

    try {
      await ref
          .read(adminRepositoryProvider)
          .setUserStatus(
            targetUid: user.uid,
            suspended: nextSuspended,
            reason: reason,
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              nextSuspended
                  ? 'Account suspended and logged.'
                  : 'Account restored and logged.',
            ),
          ),
        );
      }
      await _load();
    } catch (e) {
      if (mounted) {
        setState(() => _error = 'Failed to update account status: $e');
      }
    }
  }

  Future<void> _changeRole(AdminUserSummary user) async {
    final result = await showDialog<({AdminRole role, String reason})>(
      context: context,
      builder: (_) => _ChangeRoleDialog(user: user),
    );
    if (result == null) return;

    try {
      await ref
          .read(adminRepositoryProvider)
          .setUserRole(
            targetUid: user.uid,
            role: result.role,
            reason: result.reason,
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Role updated to ${result.role.label}.')),
        );
      }
      await _load();
    } catch (e) {
      if (mounted) {
        setState(() => _error = 'Failed to update role: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentUid = ref.watch(currentAdminSessionProvider).uid;

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text('User Management', style: theme.textTheme.displaySmall),
        const SizedBox(height: 6),
        AdminPanelCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              const Icon(Icons.lock_outline, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Privacy boundary enforced: only safe account metadata is projected here. Private journals, mood check-ins, and personal prayer records are inaccessible by design.',
                  style: theme.textTheme.bodySmall,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: TextField(
                key: const Key('users_search_field'),
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: 'Search by display name, email, UID, or role...',
                  prefixIcon: Icon(Icons.search, size: 18),
                ),
                onSubmitted: (_) => _load(),
              ),
            ),
            const SizedBox(width: 12),
            FilledButton(
              onPressed: _loading ? null : _load,
              child: const Text('Search'),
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
        else if (_users.isEmpty)
          AdminPanelCard(
            child: Text(
              'No accounts matched your search.',
              style: theme.textTheme.bodyMedium,
            ),
          )
        else
          AdminPanelCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (var i = 0; i < _users.length; i++) ...[
                  if (i > 0)
                    Divider(height: 1, color: theme.colorScheme.outline),
                  _UserRow(
                    user: _users[i],
                    isSelf: _users[i].uid == currentUid,
                    onToggleSuspend: () => _toggleSuspend(_users[i]),
                    onChangeRole: () => _changeRole(_users[i]),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

class _UserRow extends StatelessWidget {
  const _UserRow({
    required this.user,
    required this.isSelf,
    required this.onToggleSuspend,
    required this.onChangeRole,
  });

  final AdminUserSummary user;
  final bool isSelf;
  final VoidCallback onToggleSuspend;
  final VoidCallback onChangeRole;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final created = user.createdAt == null
        ? '—'
        : DateFormat('yyyy-MM-dd').format(user.createdAt!.toLocal());

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Wrap(
        spacing: 16,
        runSpacing: 12,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          SizedBox(
            width: 340,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        user.displayName,
                        style: theme.textTheme.titleMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    AdminMonochromeBadge(
                      label: user.role.label,
                      inverted: user.role == AdminRole.admin,
                    ),
                    const SizedBox(width: 6),
                    AdminMonochromeBadge(
                      label: user.accountStatus,
                      inverted: user.isSuspended,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${user.email.isEmpty ? 'No email' : user.email} · UID: ${user.uid} · Joined $created',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton(
                key: Key('user_role_btn_${user.uid}'),
                onPressed: isSelf ? null : onChangeRole,
                child: const Text('Change Role'),
              ),
              FilledButton(
                key: Key('user_suspend_btn_${user.uid}'),
                onPressed: isSelf ? null : onToggleSuspend,
                child: Text(user.isSuspended ? 'Restore' : 'Suspend'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AuditReasonDialog extends StatefulWidget {
  const _AuditReasonDialog({
    required this.title,
    required this.description,
    required this.confirmLabel,
  });

  final String title;
  final String description;
  final String confirmLabel;

  @override
  State<_AuditReasonDialog> createState() => _AuditReasonDialogState();
}

class _AuditReasonDialogState extends State<_AuditReasonDialog> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Form(
        key: _formKey,
        child: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(widget.description),
              const SizedBox(height: 14),
              TextFormField(
                key: const Key('audit_reason_input'),
                controller: _controller,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Mandatory audit reason',
                  hintText: 'At least 5 characters...',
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
          key: const Key('audit_reason_confirm'),
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.of(context).pop(_controller.text.trim());
            }
          },
          child: Text(widget.confirmLabel),
        ),
      ],
    );
  }
}

class _ChangeRoleDialog extends StatefulWidget {
  const _ChangeRoleDialog({required this.user});

  final AdminUserSummary user;

  @override
  State<_ChangeRoleDialog> createState() => _ChangeRoleDialogState();
}

class _ChangeRoleDialogState extends State<_ChangeRoleDialog> {
  final _formKey = GlobalKey<FormState>();
  final _reasonController = TextEditingController();
  late AdminRole _selected = widget.user.role;

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Assign Custom Claim Role'),
      content: Form(
        key: _formKey,
        child: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Target: ${widget.user.displayName} (${widget.user.email.isNotEmpty ? widget.user.email : widget.user.uid})',
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<AdminRole>(
                initialValue: _selected,
                decoration: const InputDecoration(labelText: 'Server Role'),
                items: AdminRole.values
                    .map(
                      (r) => DropdownMenuItem(
                        value: r,
                        child: Text('${r.label} (${r.claimValue})'),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) {
                    setState(() => _selected = v);
                  }
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                key: const Key('role_reason_input'),
                controller: _reasonController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Mandatory audit reason',
                  hintText: 'Document why this role is changing...',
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
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.of(
                context,
              ).pop((role: _selected, reason: _reasonController.text.trim()));
            }
          },
          child: const Text('Update Role'),
        ),
      ],
    );
  }
}

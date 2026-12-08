import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';

import '../../app/admin_providers.dart';
import '../../core/theme/admin_theme.dart';

class CuratedContentScreen extends ConsumerStatefulWidget {
  const CuratedContentScreen({super.key});

  @override
  ConsumerState<CuratedContentScreen> createState() =>
      _CuratedContentScreenState();
}

class _CuratedContentScreenState extends ConsumerState<CuratedContentScreen> {
  CuratedCollectionType _selected = CuratedCollectionType.scriptureCatalog;
  List<CuratedContentItem> _items = const [];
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
          .listCuratedContent(_selected);
      if (mounted) {
        setState(() {
          _items = list;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Unable to load ${_selected.label}: $e';
          _loading = false;
        });
      }
    }
  }

  Future<void> _openEditor({CuratedContentItem? existing}) async {
    final result = await showDialog<({CuratedContentItem item, String reason})>(
      context: context,
      builder: (_) => _CuratedEditorDialog(
        collection: _selected,
        existing: existing,
        defaultOrderIndex: _items.length,
      ),
    );
    if (result == null) return;

    try {
      await ref
          .read(adminRepositoryProvider)
          .upsertCuratedContent(item: result.item, reason: result.reason);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Curated entry saved and audited.')),
        );
      }
      await _load();
    } catch (e) {
      if (mounted) {
        setState(() => _error = 'Failed to save entry: $e');
      }
    }
  }

  Future<void> _deleteItem(CuratedContentItem item) async {
    final reason = await showDialog<String>(
      context: context,
      builder: (_) => _DeleteCuratedDialog(title: item.title),
    );
    if (reason == null) return;

    try {
      await ref
          .read(adminRepositoryProvider)
          .deleteCuratedContent(
            collection: _selected,
            id: item.id,
            reason: reason,
          );
      await _load();
    } catch (e) {
      if (mounted) {
        setState(() => _error = 'Failed to delete entry: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final canEdit = ref
        .watch(currentAdminSessionProvider)
        .role
        .canEditCuratedContent;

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
                  Text('Curated Content', style: theme.textTheme.displaySmall),
                  const SizedBox(height: 4),
                  Text(_selected.description, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
            if (canEdit)
              FilledButton.icon(
                key: const Key('curated_new_button'),
                onPressed: () => _openEditor(),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('New Entry'),
              ),
          ],
        ),
        const SizedBox(height: 14),
        AdminPanelCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              const Icon(Icons.menu_book_outlined, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'KJV 1769 Scripture Text is Immutable: Curated entries bind canonical Bible references to editorial framing only. Raw verse text is never editable.'
                  '${canEdit ? '' : ' (Moderator role: read-only view.)'}',
                  style: theme.textTheme.bodySmall,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final type in CuratedCollectionType.values)
              ChoiceChip(
                key: Key('curated_tab_${type.collectionId}'),
                label: Text(type.label),
                selected: _selected == type,
                onSelected: (_) {
                  setState(() => _selected = type);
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
        else if (_items.isEmpty)
          AdminPanelCard(
            child: Text(
              'No ${_selected.label.toLowerCase()} entries published yet.',
              style: theme.textTheme.bodyMedium,
            ),
          )
        else
          AdminPanelCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (var i = 0; i < _items.length; i++) ...[
                  if (i > 0)
                    Divider(height: 1, color: theme.colorScheme.outline),
                  Padding(
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    _items[i].title,
                                    style: theme.textTheme.titleMedium,
                                  ),
                                  if (_items[i].scriptureReference != null)
                                    AdminMonochromeBadge(
                                      label:
                                          '${_items[i].scriptureReference!} (KJV)',
                                    ),
                                  AdminMonochromeBadge(
                                    label: _items[i].published
                                        ? 'PUBLISHED'
                                        : 'DRAFT',
                                    inverted: _items[i].published,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                _items[i].summary,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                        if (canEdit) ...[
                          const SizedBox(width: 12),
                          IconButton(
                            tooltip: 'Edit entry',
                            onPressed: () => _openEditor(existing: _items[i]),
                            icon: const Icon(Icons.edit_outlined, size: 18),
                          ),
                          IconButton(
                            tooltip: 'Delete entry',
                            onPressed: () => _deleteItem(_items[i]),
                            icon: const Icon(Icons.delete_outline, size: 18),
                          ),
                        ],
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

class _CuratedEditorDialog extends StatefulWidget {
  const _CuratedEditorDialog({
    required this.collection,
    required this.defaultOrderIndex,
    this.existing,
  });

  final CuratedCollectionType collection;
  final int defaultOrderIndex;
  final CuratedContentItem? existing;

  @override
  State<_CuratedEditorDialog> createState() => _CuratedEditorDialogState();
}

class _CuratedEditorDialogState extends State<_CuratedEditorDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl = TextEditingController(
    text: widget.existing?.title ?? '',
  );
  late final TextEditingController _refCtrl = TextEditingController(
    text: widget.existing?.scriptureReference ?? '',
  );
  late final TextEditingController _summaryCtrl = TextEditingController(
    text: widget.existing?.summary ?? '',
  );
  late final TextEditingController _tagCtrl = TextEditingController(
    text: widget.existing?.tag ?? '',
  );
  late final TextEditingController _orderCtrl = TextEditingController(
    text: '${widget.existing?.orderIndex ?? widget.defaultOrderIndex}',
  );
  final _reasonCtrl = TextEditingController();
  late bool _published = widget.existing?.published ?? true;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _refCtrl.dispose();
    _summaryCtrl.dispose();
    _tagCtrl.dispose();
    _orderCtrl.dispose();
    _reasonCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.existing == null
            ? 'New ${widget.collection.label} Entry'
            : 'Edit ${widget.collection.label} Entry',
      ),
      content: Form(
        key: _formKey,
        child: SizedBox(
          width: 480,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'KJV 1769 verse text is strictly immutable. Supply a canonical Scripture reference only.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  key: const Key('curated_title_input'),
                  controller: _titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Editorial Title',
                  ),
                  validator: CuratedContentValidator.validateTitle,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const Key('curated_ref_input'),
                  controller: _refCtrl,
                  decoration: InputDecoration(
                    labelText:
                        widget.collection == CuratedCollectionType.announcements
                        ? 'Optional KJV Reference'
                        : 'Canonical KJV Reference',
                    hintText: 'e.g. Psalm 23:1-6 or 1 John 4:18',
                  ),
                  validator: (v) => CuratedContentValidator.validateReference(
                    collection: widget.collection,
                    reference: v,
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const Key('curated_summary_input'),
                  controller: _summaryCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Pastoral / Editorial Summary',
                  ),
                  validator: CuratedContentValidator.validateSummary,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _tagCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Tag / Mood Key (optional)',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 110,
                      child: TextFormField(
                        controller: _orderCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Order'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Published to Qavah clients'),
                  value: _published,
                  onChanged: (v) => setState(() => _published = v),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  key: const Key('curated_reason_input'),
                  controller: _reasonCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Mandatory audit reason',
                    hintText: 'Document why this entry is being saved...',
                  ),
                  validator: CuratedContentValidator.validateAuditReason,
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const Key('curated_save_button'),
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              final item = CuratedContentItem(
                id: widget.existing?.id ?? '',
                collection: widget.collection,
                title: _titleCtrl.text.trim(),
                summary: _summaryCtrl.text.trim(),
                published: _published,
                scriptureReference: _refCtrl.text.trim().isEmpty
                    ? null
                    : _refCtrl.text.trim(),
                tag: _tagCtrl.text.trim().isEmpty ? null : _tagCtrl.text.trim(),
                orderIndex: int.tryParse(_orderCtrl.text.trim()) ?? 0,
              );
              Navigator.of(context)
                  .pop((item: item, reason: _reasonCtrl.text.trim()));
            }
          },
          child: const Text('Save Entry'),
        ),
      ],
    );
  }
}

class _DeleteCuratedDialog extends StatefulWidget {
  const _DeleteCuratedDialog({required this.title});

  final String title;

  @override
  State<_DeleteCuratedDialog> createState() => _DeleteCuratedDialogState();
}

class _DeleteCuratedDialogState extends State<_DeleteCuratedDialog> {
  final _formKey = GlobalKey<FormState>();
  final _reasonCtrl = TextEditingController();

  @override
  void dispose() {
    _reasonCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Delete "${widget.title}"?'),
      content: Form(
        key: _formKey,
        child: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'This removes the curated metadata document and records an immutable audit log entry.',
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _reasonCtrl,
                decoration: const InputDecoration(
                  labelText: 'Mandatory audit reason',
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
              Navigator.of(context).pop(_reasonCtrl.text.trim());
            }
          },
          child: const Text('Delete'),
        ),
      ],
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';

/// Tracks how many modal editor sheets are currently open so the floating
/// bottom navigation bar smoothly slides down out of the way.
class ActiveModalSheetCountNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void increment() => state = state + 1;

  void decrement() => state = state > 0 ? state - 1 : 0;
}

final activeModalSheetCountProvider =
    NotifierProvider<ActiveModalSheetCountNotifier, int>(
      ActiveModalSheetCountNotifier.new,
    );

/// True whenever any Prayer, Fasting, Journal, or Calendar Event editor sheet
/// is open, instructing `_QavahRootShell` to slide the bottom nav bar down.
final bottomNavHiddenProvider = Provider<bool>(
  (ref) => ref.watch(activeModalSheetCountProvider) > 0,
);

/// Standardized Monochrome Editorial modal editor frame with:
/// - Automatic bottom-navigation slide-down while open
/// - Pinned top header (drag handle, title, optional action, close icon)
/// - Scrollable middle form body
/// - Pinned sticky footer sitting directly above the soft keyboard with
///   clear **Cancel** and **OK / Save** buttons that never scroll off-screen.
class QavahEditorSheetFrame extends ConsumerStatefulWidget {
  const QavahEditorSheetFrame({
    super.key,
    required this.title,
    required this.body,
    required this.confirmLabel,
    required this.onConfirm,
    this.confirmButtonKey,
    this.loading = false,
    this.headerTrailing,
    this.errorText,
  });

  final String title;
  final Widget body;
  final String confirmLabel;
  final VoidCallback onConfirm;
  final Key? confirmButtonKey;
  final bool loading;
  final Widget? headerTrailing;
  final String? errorText;

  @override
  ConsumerState<QavahEditorSheetFrame> createState() =>
      _QavahEditorSheetFrameState();
}

class _QavahEditorSheetFrameState extends ConsumerState<QavahEditorSheetFrame> {
  late final ActiveModalSheetCountNotifier _modalCountNotifier;

  @override
  void initState() {
    super.initState();
    _modalCountNotifier = ref.read(activeModalSheetCountProvider.notifier);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _modalCountNotifier.increment();
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _modalCountNotifier.decrement();
    });
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.90;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Drag handle
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 10, bottom: 4),
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.outlineVariant,
                    borderRadius: BorderRadius.circular(QavahRadii.full),
                  ),
                ),
              ),
              // Pinned header bar
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  QavahSpacing.pageMargin,
                  QavahSpacing.gutterSm,
                  QavahSpacing.gutterSm,
                  QavahSpacing.gutterSm,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.title,
                        style: QavahTypography.headlineMd.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                    ?widget.headerTrailing,
                    IconButton(
                      tooltip: 'Close',
                      onPressed: widget.loading
                          ? null
                          : () => Navigator.of(context).pop(),
                      icon: Icon(Icons.close, color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: colors.outlineVariant),
              // Scrollable form body
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    QavahSpacing.pageMargin,
                    QavahSpacing.gutterMd,
                    QavahSpacing.pageMargin,
                    QavahSpacing.gutterLg,
                  ),
                  child: widget.body,
                ),
              ),
              if (widget.errorText != null && widget.errorText!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    QavahSpacing.pageMargin,
                    0,
                    QavahSpacing.pageMargin,
                    QavahSpacing.gutterSm,
                  ),
                  child: Text(
                    widget.errorText!,
                    style: QavahTypography.labelSm.copyWith(
                      color: colors.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              // Pinned OK / Save bar (always visible above keyboard)
              Divider(height: 1, color: colors.outlineVariant),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  QavahSpacing.pageMargin,
                  QavahSpacing.gutterMd,
                  QavahSpacing.pageMargin,
                  QavahSpacing.gutterMd,
                ),
                child: Row(
                  children: [
                    TextButton(
                      onPressed: widget.loading
                          ? null
                          : () => Navigator.of(context).pop(),
                      child: Text(
                        'Cancel',
                        style: QavahTypography.labelLg.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    const SizedBox(width: QavahSpacing.gutterMd),
                    Expanded(
                      child: QavahPillButton(
                        key: widget.confirmButtonKey,
                        label: widget.confirmLabel,
                        icon: Icons.check,
                        expanded: true,
                        loading: widget.loading,
                        onPressed: widget.onConfirm,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

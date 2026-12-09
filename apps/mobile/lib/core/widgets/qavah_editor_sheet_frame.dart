import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';

/// Standardized Monochrome Editorial modal editor frame with:
/// - Pinned top header (drag handle, title, optional action, close icon)
/// - Scrollable middle form body
/// - Pinned sticky footer sitting directly above the soft keyboard with
///   clear **Cancel** and **OK / Save** buttons that never scroll off-screen.
class QavahEditorSheetFrame extends StatelessWidget {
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
                        title,
                        style: QavahTypography.headlineMd.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                    ?headerTrailing,
                    IconButton(
                      tooltip: 'Close',
                      onPressed: loading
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
                  child: body,
                ),
              ),
              if (errorText != null && errorText!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    QavahSpacing.pageMargin,
                    0,
                    QavahSpacing.pageMargin,
                    QavahSpacing.gutterSm,
                  ),
                  child: Text(
                    errorText!,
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
                      onPressed: loading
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
                        key: confirmButtonKey,
                        label: confirmLabel,
                        icon: Icons.check,
                        expanded: true,
                        loading: loading,
                        onPressed: onConfirm,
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

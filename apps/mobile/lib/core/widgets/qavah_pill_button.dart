import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';

enum QavahPillButtonVariant { primary, secondary }

/// Fully rounded monochrome pill button matching `button-primary`,
/// `button-secondary`, and `button-with-icon` from the UX design system.
class QavahPillButton extends StatelessWidget {
  const QavahPillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = QavahPillButtonVariant.primary,
    this.icon,
    this.compact = false,
    this.expanded = false,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final QavahPillButtonVariant variant;
  final IconData? icon;
  final bool compact;
  final bool expanded;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final isPrimary = variant == QavahPillButtonVariant.primary;
    final foreground = isPrimary ? colors.onPrimary : colors.onSurface;
    final background = isPrimary ? colors.primary : colors.surfaceContainerHigh;

    final padding = compact
        ? const EdgeInsets.symmetric(
            horizontal: QavahSpacing.gutterMd,
            vertical: QavahSpacing.gutterSm,
          )
        : const EdgeInsets.symmetric(
            horizontal: QavahSpacing.gutterXl,
            vertical: QavahSpacing.gutterMd,
          );

    final textStyle =
        (compact ? QavahTypography.labelSm : QavahTypography.labelLg).copyWith(
          color: foreground,
        );

    final child = loading
        ? SizedBox(
            height: 18,
            width: 18,
            child: CircularProgressIndicator(strokeWidth: 2, color: foreground),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: compact ? 16 : 18, color: foreground),
                const SizedBox(width: QavahSpacing.gutterXs),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle,
                ),
              ),
            ],
          );

    final button = Material(
      color: background,
      shape: StadiumBorder(
        side: isPrimary
            ? BorderSide.none
            : BorderSide(color: colors.outlineVariant),
      ),
      child: InkWell(
        onTap: loading ? null : onPressed,
        customBorder: const StadiumBorder(),
        child: Padding(padding: padding, child: child),
      ),
    );

    if (expanded) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }
}

/// Circular 36dp/40dp monochrome utility icon button used in top headers.
class QavahIconPillButton extends StatelessWidget {
  const QavahIconPillButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
    this.size = 36,
    this.active = false,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback? onPressed;
  final double size;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final bg = active ? colors.primary : colors.surfaceContainer;
    final fg = active ? colors.onPrimary : colors.onSurface;

    return Semantics(
      label: semanticLabel,
      button: true,
      child: Tooltip(
        message: semanticLabel,
        child: Material(
          color: bg,
          shape: CircleBorder(
            side: active
                ? BorderSide.none
                : BorderSide(color: colors.outlineVariant),
          ),
          child: InkWell(
            onTap: onPressed,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: size,
              height: size,
              child: Icon(icon, size: 18, color: fg),
            ),
          ),
        ),
      ),
    );
  }
}

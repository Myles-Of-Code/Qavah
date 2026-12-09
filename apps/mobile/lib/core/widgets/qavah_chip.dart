import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';

/// Monochrome filter or metadata pill chip matching `chip-action`,
/// `chip-filter-selected`, and `chip-with-icon` from the UX design system.
class QavahChip extends StatelessWidget {
  const QavahChip({
    super.key,
    required this.label,
    this.selected = false,
    this.icon,
    this.onTap,
  });

  final String label;
  final bool selected;
  final IconData? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final bg = selected ? colors.primary : colors.surfaceContainer;
    final fg = selected ? colors.onPrimary : colors.onSurfaceVariant;

    return Semantics(
      selected: selected,
      button: onTap != null,
      label: label,
      child: Material(
        color: bg,
        shape: StadiumBorder(
          side: selected
              ? BorderSide.none
              : BorderSide(color: colors.outlineVariant),
        ),
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: QavahSpacing.gutterMd,
              vertical: QavahSpacing.gutterXs + 2,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 14, color: fg),
                  const SizedBox(width: QavahSpacing.gutterXs),
                ],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: QavahTypography.labelSm.copyWith(color: fg),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

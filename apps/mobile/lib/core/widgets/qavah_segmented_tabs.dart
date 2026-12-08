import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';

/// Monochrome segmented pill tab control matching 2-tab (`Reader | Saved`) and
/// 3-tab (`Prayer | Fasting | Prayer Circle`, `Light | Dark | System`) designs.
class QavahSegmentedTabs extends StatelessWidget {
  const QavahSegmentedTabs({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final useCompact = labels.length >= 3;

    return Container(
      padding: const EdgeInsets.all(QavahSpacing.gutterXs),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(QavahRadii.full),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++)
            Expanded(
              child: Semantics(
                selected: i == selectedIndex,
                button: true,
                label: labels[i],
                child: GestureDetector(
                  onTap: () => onSelected(i),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: QavahMotion.stateChange,
                    curve: QavahMotion.stateChangeCurve,
                    padding: const EdgeInsets.symmetric(
                      vertical: QavahSpacing.gutterSm,
                      horizontal: QavahSpacing.gutterSm,
                    ),
                    decoration: BoxDecoration(
                      color: i == selectedIndex
                          ? colors.primary
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(QavahRadii.full),
                    ),
                    alignment: Alignment.center,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        labels[i],
                        maxLines: 1,
                        style:
                            (useCompact
                                    ? QavahTypography.labelSm
                                    : QavahTypography.labelLg)
                                .copyWith(
                                  color: i == selectedIndex
                                      ? colors.onPrimary
                                      : colors.onSurfaceVariant,
                                  fontWeight: i == selectedIndex
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

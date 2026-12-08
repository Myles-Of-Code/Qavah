import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';

/// Grouped monochrome container with 16px corners and 1px hairline dividers,
/// matching `list-two-line` and `list-trailing-action` in the HTML designs.
class QavahListGroup extends StatelessWidget {
  const QavahListGroup({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(QavahRadii.lg),
      child: Container(
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(QavahRadii.lg),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < children.length; i++) ...[
              children[i],
              if (i < children.length - 1)
                Divider(height: 1, thickness: 1, color: colors.outlineVariant),
            ],
          ],
        ),
      ),
    );
  }
}

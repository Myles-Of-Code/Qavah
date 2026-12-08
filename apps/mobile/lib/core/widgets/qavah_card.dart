import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';

enum QavahCardVariant { elevated, action, inverted }

/// Monochrome editorial card matching `card-elevated`, `card-action`, and
/// inverted banner containers across the supplied Qavah HTML designs.
class QavahCard extends StatelessWidget {
  const QavahCard({
    super.key,
    required this.child,
    this.variant = QavahCardVariant.elevated,
    this.padding = const EdgeInsets.all(QavahSpacing.gutterLg),
    this.borderRadius = QavahRadii.lg,
    this.onTap,
    this.semanticLabel,
  });

  final Widget child;
  final QavahCardVariant variant;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final VoidCallback? onTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final bgColor = switch (variant) {
      QavahCardVariant.elevated => colors.surfaceContainerLow,
      QavahCardVariant.action => colors.surfaceContainer,
      QavahCardVariant.inverted => colors.primary,
    };

    final border = variant == QavahCardVariant.inverted
        ? null
        : Border.all(color: colors.outlineVariant);

    final radius = BorderRadius.circular(borderRadius);

    Widget content = AnimatedContainer(
      duration: QavahMotion.stateChange,
      curve: QavahMotion.stateChangeCurve,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: radius,
        border: border,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: onTap == null
            ? Padding(padding: padding, child: child)
            : InkWell(
                onTap: onTap,
                borderRadius: radius,
                child: Padding(padding: padding, child: child),
              ),
      ),
    );

    if (semanticLabel != null) {
      content = Semantics(
        label: semanticLabel,
        button: onTap != null,
        child: content,
      );
    }

    return content;
  }
}

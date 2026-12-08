import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_card.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';

/// Calm, non-judgmental empty state template adhering to Qavah's voice guidelines.
class QavahEmptyState extends StatelessWidget {
  const QavahEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return QavahCard(
      padding: const EdgeInsets.all(QavahSpacing.gutterXl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: colors.surfaceContainer,
              shape: BoxShape.circle,
              border: Border.all(color: colors.outlineVariant),
            ),
            child: Icon(icon, size: 22, color: colors.onSurface),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          Text(
            title,
            textAlign: TextAlign.center,
            style: QavahTypography.titleMd.copyWith(color: colors.onSurface),
          ),
          const SizedBox(height: QavahSpacing.gutterXs),
          Text(
            message,
            textAlign: TextAlign.center,
            style: QavahTypography.bodyMd.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: QavahSpacing.gutterLg),
            QavahPillButton(
              label: actionLabel!,
              onPressed: onAction,
              compact: true,
            ),
          ],
        ],
      ),
    );
  }
}

/// Calm monochrome loading indicator.
class QavahLoadingState extends StatelessWidget {
  const QavahLoadingState({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(QavahSpacing.gutterXl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: colors.primary,
              ),
            ),
            if (message != null) ...[
              const SizedBox(height: QavahSpacing.gutterMd),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: QavahTypography.bodyMd.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Calm monochrome error view with retry support.
class QavahErrorState extends StatelessWidget {
  const QavahErrorState({
    super.key,
    required this.title,
    required this.message,
    this.onRetry,
  });

  final String title;
  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return QavahEmptyState(
      icon: Icons.error_outline,
      title: title,
      message: message,
      actionLabel: onRetry != null ? 'Try again' : null,
      onAction: onRetry,
    );
  }
}

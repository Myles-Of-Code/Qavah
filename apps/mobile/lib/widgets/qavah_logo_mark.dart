import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Vector rendering of the approved Qavah monochrome brand mark
/// (`viewBox="0 0 24 24"`, circle + stylized Q tail).
class QavahLogoMark extends StatelessWidget {
  const QavahLogoMark({
    super.key,
    this.size = 64,
    this.iconSize = 34,
    this.borderRadius = 16,
  });

  final double size;
  final double iconSize;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Semantics(
      label: 'Qavah logo',
      image: true,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: colorScheme.primary,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        alignment: Alignment.center,
        child: CustomPaint(
          size: Size.square(iconSize),
          painter: QavahLogoMarkPainter(strokeColor: colorScheme.onPrimary),
        ),
      ),
    );
  }
}

/// Paints the canonical Qavah brand mark (`viewBox="0 0 24 24"`), with optional
/// [circleProgress] and [tailProgress] in `[0, 1]` for animated reveals.
class QavahLogoMarkPainter extends CustomPainter {
  const QavahLogoMarkPainter({
    required this.strokeColor,
    this.circleProgress = 1.0,
    this.tailProgress = 1.0,
  });

  final Color strokeColor;
  final double circleProgress;
  final double tailProgress;

  /// Builds the stylized ribbon/cord Q tail in the target [size].
  static Path buildTailPath(Size size) {
    final sx = size.width / 24.0;
    final sy = size.height / 24.0;
    // <path d="M7.2 14.8C8.5 11.8 11.8 11.5 14.5 14.2C16.2 15.9 17.5 17.8 16.5 18.8C15.5 19.8 13.5 18.2 11.8 16.8" />
    return Path()
      ..moveTo(7.2 * sx, 14.8 * sy)
      ..cubicTo(8.5 * sx, 11.8 * sy, 11.8 * sx, 11.5 * sy, 14.5 * sx, 14.2 * sy)
      ..cubicTo(
        16.2 * sx,
        15.9 * sy,
        17.5 * sx,
        17.8 * sy,
        16.5 * sx,
        18.8 * sy,
      )
      ..cubicTo(
        15.5 * sx,
        19.8 * sy,
        13.5 * sx,
        18.2 * sy,
        11.8 * sx,
        16.8 * sy,
      );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 24.0;
    final sy = size.height / 24.0;

    final paint = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.9 * sx
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final cProgress = circleProgress.clamp(0.0, 1.0);
    final tProgress = tailProgress.clamp(0.0, 1.0);

    // <circle cx="11.5" cy="10.5" r="6.5" />
    final center = Offset(11.5 * sx, 10.5 * sy);
    final radius = 6.5 * sx;
    if (cProgress >= 1.0) {
      canvas.drawCircle(center, radius, paint);
    } else if (cProgress > 0.0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi * 0.65,
        math.pi * 2 * cProgress,
        false,
        paint,
      );
    }

    if (tProgress > 0.0) {
      final tailPath = buildTailPath(size);
      if (tProgress >= 1.0) {
        canvas.drawPath(tailPath, paint);
      } else {
        for (final metric in tailPath.computeMetrics()) {
          final partial = metric.extractPath(0, metric.length * tProgress);
          canvas.drawPath(partial, paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(QavahLogoMarkPainter oldDelegate) {
    return oldDelegate.strokeColor != strokeColor ||
        oldDelegate.circleProgress != circleProgress ||
        oldDelegate.tailProgress != tailProgress;
  }
}

import 'package:material_ui/material_ui.dart';

/// Vector rendering of the unified Qavah monochrome brand mark
/// (`viewBox="0 0 24 24"`, circle + stylized Q tail), matching the mobile Sign-In mark.
class QavahAdminLogoMark extends StatelessWidget {
  const QavahAdminLogoMark({
    super.key,
    this.size = 36,
    this.iconSize = 20,
    this.borderRadius = 10,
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
          painter: _QavahAdminLogoPainter(strokeColor: colorScheme.onPrimary),
        ),
      ),
    );
  }
}

class _QavahAdminLogoPainter extends CustomPainter {
  const _QavahAdminLogoPainter({required this.strokeColor});

  final Color strokeColor;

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

    canvas.drawCircle(Offset(11.5 * sx, 10.5 * sy), 6.5 * sx, paint);

    final path = Path()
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

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_QavahAdminLogoPainter oldDelegate) {
    return oldDelegate.strokeColor != strokeColor;
  }
}

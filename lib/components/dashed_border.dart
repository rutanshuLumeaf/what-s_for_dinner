part of 'components.dart';

class DashedBorderContainer extends StatelessWidget {
  final Widget child;
  final Color color;
  final double strokeHeight;
  final double strokeWidth;
  final double dashGap;
  final double borderRadius;
  final EdgeInsets padding;

  const DashedBorderContainer({
    super.key,
    required this.child,
    required this.color,
    this.strokeHeight = 1.5,
    this.strokeWidth = 6,
    this.dashGap = 3,
    this.borderRadius = 0,
    this.padding = const EdgeInsets.all(Spacing.medium),
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      foregroundPainter: _DashedBorderPainter(
        color: color,
        strokeWidth: strokeHeight,
        dashWidth: strokeWidth,
        dashGap: dashGap,
        borderRadius: borderRadius,
      ),
      child: Padding(
        padding: padding,
        child: child,
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashWidth;
  final double dashGap;
  final double borderRadius;

  _DashedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashWidth,
    required this.dashGap,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Inset the rect by half strokeWidth so the border draws fully inside
    final double inset = strokeWidth / 2;
    final double r = borderRadius.clamp(0.0, size.shortestSide / 2).toDouble();

    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(inset, inset, size.width - inset * 2, size.height - inset * 2),
      Radius.circular(r),
    );

    final path = Path()..addRRect(rect);
    final dashedPath = _createDashedPath(path);

    canvas.drawPath(dashedPath, paint);
  }

  Path _createDashedPath(Path source) {
    final Path dest = Path();

    for (final metric in source.computeMetrics()) {
      double distance = 0.0;

      while (distance < metric.length) {
        final double len = dashWidth;

        dest.addPath(
          metric.extractPath(distance, distance + len),
          Offset.zero,
        );

        distance += dashWidth + dashGap;
      }
    }

    return dest;
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.dashWidth != dashWidth ||
        oldDelegate.dashGap != dashGap ||
        oldDelegate.borderRadius != borderRadius;
  }
}
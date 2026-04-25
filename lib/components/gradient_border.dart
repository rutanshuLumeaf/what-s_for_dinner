import 'package:flutter/widgets.dart';

class GradientBorderContainer extends BoxBorder {
  const GradientBorderContainer({
    required this.gradient,
    this.width = 1.0,
    this.borderRadius,
  });

  final Gradient gradient;
  final double width;
  final BorderRadius? borderRadius;

  @override
  BorderSide get bottom => BorderSide.none;

  @override
  BorderSide get top => BorderSide.none;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(width);

  @override
  bool get isUniform => true;

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    TextDirection? textDirection,
    BoxShape shape = BoxShape.rectangle,
    BorderRadius? borderRadius,
  }) {
    final radius = borderRadius ?? this.borderRadius;
    switch (shape) {
      case BoxShape.circle:
        assert(
          radius == null,
          'A borderRadius can be given for rectangle containers.',
        );
        _paintCircle(canvas, rect);
        break;
      case BoxShape.rectangle:
        if (radius != null) {
          _paintRRect(canvas, rect, radius);
          return;
        }
        _paintRect(canvas, rect);
        break;
    }
  }

  void _paintRect(Canvas canvas, Rect rect) {
    canvas.drawRect(rect.deflate(width / 2), _getPaint(rect));
  }

  void _paintRRect(Canvas canvas, Rect rect, BorderRadius borderRadius) {
    final rectt = borderRadius.toRRect(rect).deflate(width / 2);
    canvas.drawRRect(rectt, _getPaint(rect));
  }

  void _paintCircle(Canvas canvas, Rect rect) {
    final paint = _getPaint(rect);
    final radius = (rect.shortestSide - width) / 2.0;
    canvas.drawCircle(rect.center, radius, paint);
  }

  @override
  ShapeBorder scale(double t) {
    return this;
  }

  Paint _getPaint(Rect rect) {
    return Paint()
      ..strokeWidth = width
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke;
  }
}

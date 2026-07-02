part of '../onboarding.dart';

class _SkipAndNextButton extends StatelessWidget {
  const _SkipAndNextButton();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<OnBoardingProvider>();

    final progress = context.select<OnBoardingProvider, double>(
          (value) => value.progress,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CommonButton.cupertino(
          onTap: provider.skip,
          child: Container(
            padding: const EdgeInsets.symmetric(
                horizontal: Spacing.medium,
                vertical: 6
            ),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border.all(
                color: context.colorScheme.outline,
              ),
              borderRadius: ShapeBorderRadius.large,
            ),
            child: Text(
              "Skip",
              style: context.textTheme.titleLarge?.copyWith(
                  color: context.colorScheme.onSurface,
                  fontWeight: FontWeight.w500
              ),
            ),
          ),
        ),

        CommonButton.cupertino(
          onTap: provider.nextPage,
          child: _AnimatedArrowButton(progress: progress),
        ),
      ],
    );
  }
}



class _AnimatedArrowButton extends StatelessWidget {
  final double progress;

  const _AnimatedArrowButton({required this.progress});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      height: 70,
      child: Stack(
        alignment: Alignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: progress),
            duration: 400.milliseconds,
            curve: Curves.easeInOut,
            builder: (context, value, _) {
              return CustomPaint(
                size: const Size(70, 70),
                painter: _ArcProgressPainter(
                  progress: value,
                  color: context.colorScheme.primary,
                  trackColor: Colors.transparent,
                  strokeWidth: 3,
                ),
              );
            },
          ),
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: context.colorScheme.primary,
              shape: BoxShape.circle,
            ),
            child: Center(child: Assets.icons.onboard.icArrowRight.svg()),
          ),
        ],
      ),
    );
  }
}


class _ArcProgressPainter extends CustomPainter {
  final double progress;
  final Color color;
  final Color trackColor;
  final double strokeWidth;

  const _ArcProgressPainter({
    required this.progress,
    required this.color,
    required this.trackColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - strokeWidth / 2;
    const startAngle = -3.141592653589793 / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    final progressPaint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      2 * 3.141592653589793 * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_ArcProgressPainter old) =>
      old.progress != progress || old.color != color;
}



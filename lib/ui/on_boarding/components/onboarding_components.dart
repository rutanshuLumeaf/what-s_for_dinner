part of '../onboarding.dart';


class _OnBoardingImage extends StatelessWidget {
  const _OnBoardingImage();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<OnBoardingProvider>();

    final totalPages = context.select<OnBoardingProvider, int>(
          (value) => value.totalPages,
    );

    return PageView.builder(
      physics: NeverScrollableScrollPhysics(),
      controller: provider.pageController,
      onPageChanged: provider.setIndex,
      itemCount: totalPages,
      itemBuilder: (context, index) {
        final page = provider.pages[index];

        return Align(
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Spacing.xLarge,
            ),
            child: page.image.image(
              height: 276.0,
              fit: BoxFit.contain,
            ),
          ),
        );
      },
    );
  }
}


class _OnBoardingDetails extends StatelessWidget {
  const _OnBoardingDetails();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<OnBoardingProvider>();

    final currentIndex = context.select<OnBoardingProvider, int>(
          (value) => value.currentIndex,
    );
    final totalPages = context.select<OnBoardingProvider, int>(
          (value) => value.totalPages,
    );


    final progress = context.select<OnBoardingProvider, double>(
          (value) => value.progress,
    );

    final currentPage = context.select<OnBoardingProvider, OnBoardingData>(
          (value) => value.currentPage,
    );
    return           Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.xLarge,
        vertical: Spacing.normal,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(Spacing.xLarge),
          topRight: Radius.circular(Spacing.xLarge),
        ),
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.shadow.withColorOpacity(0.12),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              totalPages,
                  (i) {
                final isActive = i == currentIndex;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: AnimatedContainer(
                    duration:  300.milliseconds,
                    height: 8,
                    width: isActive ? 40 : 10,
                    decoration: BoxDecoration(
                      color: isActive
                          ? context.colorScheme.primary
                          : context.colorScheme.surfaceContainerLow,
                      borderRadius: ShapeBorderRadius.large,
                    ),
                  ),
                );
              },
            ),
          ),

          const Gap(Spacing.xLarge),

          AnimatedSwitcher(
            duration: 250.milliseconds,
            child: Column(
              key: ValueKey(currentIndex),
              children: [
                Text(
                  currentPage.title,
                  textAlign: TextAlign.center,
                  style: context.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: context.colorScheme.onSurface
                  ),
                ),

                const Gap(Spacing.small),

                Text(
                  currentPage.subTitle,
                  textAlign: TextAlign.center,
                  style: context.textTheme.bodyLarge?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500
                  ),
                ),
              ],
            ),
          ),

          const Gap(Spacing.xLarge),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonButton.cupertino(
                onTap: provider.skip,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: Spacing.medium,
                      vertical: Spacing.xSmall
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: context.colorScheme.outline,
                    ),
                    borderRadius: ShapeBorderRadius.large,
                  ),
                  child:  Text(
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
          ),

          const Gap(Spacing.xxLarge),
        ],
      ),
    )
    ;
  }
}


class _AnimatedArrowButton extends StatelessWidget {
  final double progress;

  const _AnimatedArrowButton({required this.progress});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 64,
      height: 64,
      child: Stack(
        alignment: Alignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: progress),
            duration: 250.milliseconds,
            curve: Curves.easeInOut,
            builder: (context, value, _) {
              return CustomPaint(
                size: const Size(64, 64),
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
            width: 52,
            height: 52,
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



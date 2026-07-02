part of '../onboarding.dart';



class _OnBoardingDetails extends StatelessWidget {
  const _OnBoardingDetails();

  @override
  Widget build(BuildContext context) {

    final currentIndex = context.select<OnBoardingProvider, int>(
          (value) => value.currentIndex,
    );

    final currentPage = context.select<OnBoardingProvider, OnBoardingData>(
          (value) => value.currentPage,
    );
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.xLarge,
        vertical: Spacing.normal,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: const BorderRadius.only(
          topLeft: RadiusValues.xLarge,
          topRight: RadiusValues.xLarge,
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
          _Indicators(),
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

                const Gap(Spacing.medium),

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

          const Gap(Spacing.xxLarge),

          _SkipAndNextButton(),

          const Gap(Spacing.normal),
        ],
      ),
    )
    ;
  }
}


class _Indicators extends StatelessWidget {
  const _Indicators();

  @override
  Widget build(BuildContext context) {
    final totalPages = context.select<OnBoardingProvider, int>(
          (value) => value.totalPages,
    );
    final currentIndex = context.select<OnBoardingProvider, int>(
          (value) => value.currentIndex,
    );


    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        totalPages,
            (i) {
          final isActive = i == currentIndex;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: Spacing.xSmall),
            child: AnimatedContainer(
              duration: 300.milliseconds,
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
    );
  }
}

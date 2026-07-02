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
      onPageChanged: provider.onPageChanged,
      itemCount: totalPages,
      itemBuilder: (context, index) {
        final page = provider.pages[index];

        return Align(
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Spacing.xLarge,
            ),
            child: Image(image: AssetImage(page.image), height: 276.0,
              fit: BoxFit.contain,),
          ),
        );
      },
    );
  }
}

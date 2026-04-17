part of 'onboarding.dart';

class OnBoardingData {
  final AssetGenImage image;
  final String title;
  final String subTitle;

  const OnBoardingData({
    required this.image,
    required this.title,
    required this.subTitle,
  });
}

final class OnBoardingProvider extends BaseProvider {
  OnBoardingProvider({required super.context}) {
    pageController = PageController();
  }

  late final PageController pageController;

  int currentIndex = 0;

  final List<OnBoardingData> pages = [
    OnBoardingData(
      image: Assets.images.onboard.first,
      title: "Never wonder what's for dinner again",
      subTitle:
      "Plan your weekly meals in minutes, and stay organized all week.",
    ),
    OnBoardingData(
      image: Assets.images.onboard.second,
      title: "Turn your meal plans into smart grocery lists",
      subTitle:
      "Auto-scale ingredients for any number of people no calculations needed.",
    ),
    OnBoardingData(
      image: Assets.images.onboard.third,
      title: "Simplify your weekly cooking routine",
      subTitle:
      "Schedule your meals, organize your calendar, and cook stress-free every week.",
    ),
  ];

  int get totalPages => pages.length;

  OnBoardingData get currentPage => pages[currentIndex];

  double get progress => (currentIndex + 1) / totalPages;

  bool get isLastPage => currentIndex == totalPages - 1;

  void setIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }

  void nextPage() {
    if (!isLastPage) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Preference().showOnBoarding = false;

      context.navigator.pushNamedAndRemoveUntil(
        SignInScreen.routeName,
            (route) => false,
      );
    }
  }

  void skip() {
    Preference().showOnBoarding = false;

    context.navigator.pushNamedAndRemoveUntil(
      SignInScreen.routeName,
          (route) => false,
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
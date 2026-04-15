part of 'resources.dart';

abstract interface class AppGradients {
  static const Gradient splashGradient = LinearGradient(colors: [
    Color(0XFFE6F6ED),
    Color(0XFFBFE8D0),
  ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const Gradient filledButtonGradient = LinearGradient(colors: [
    Color(0XFF348C47),
    Color(0XFF41A755),
  ]);

}

class AppColors {
  static const Color splashItems = Color(0XFF0D2B13);
}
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

  static  Gradient carouselImageGradient = LinearGradient(colors: [
    Color(0xFF0B111E).withColorOpacity(0.75),
    Color(0xFF0B111E).withColorOpacity(0.0),
  ]);

  static const Gradient ingredientActiveBorderGradient = LinearGradient(colors: [
    Color(0XFF8FD7AF),
    Color(0XFFBFE8D0),
  ],
  );




  static const Gradient ingredientBorderGradient = LinearGradient(colors: [
    Color(0xFFF5F7FA),
    Color(0xFFE4E7EC),
  ]);

  static const Gradient  bottomBarGradient = LinearGradient(colors: [
    Color(0XFF62C78F),
    Color(0XFF41A755),
  ]);

}


abstract interface class AppColors {
  static const Color splashItems = Color(0XFF0D2B13);
}

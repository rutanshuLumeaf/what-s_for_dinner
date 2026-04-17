abstract interface class AppConstants {

  static final RegExp emailRegExp = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  );


  /// Password must contain:
  /// - At least 8 characters
  /// - One uppercase letter
  /// - One number
  /// - One special character
  static final RegExp passwordRegExp = RegExp(
    r'^(?=.*[A-Z])(?=.*[0-9])(?=.*[!@#\$%^&*(),.?":{}|<>_\-\\/]).{8,}$',
  );
} 
part of 'resources.dart';

class RecipeCategoryColor extends ThemeExtension<RecipeCategoryColor> {
  final Color breakfastBackground;
  final Color lunchBackground;
  final Color dinnerBackground;
  final Color breakfast;
  final Color lunch;
  final Color dinner;

  const RecipeCategoryColor({
    required this.breakfastBackground,
    required this.lunchBackground,
    required this.dinnerBackground,
    required this.breakfast,
    required this.lunch,
    required this.dinner,
  });

  @override
  RecipeCategoryColor lerp(
    covariant ThemeExtension<RecipeCategoryColor>? other,
    double t,
  ) {
    if (other is! RecipeCategoryColor) return this;

    return RecipeCategoryColor(
      breakfastBackground: Color.lerp(breakfastBackground, other.breakfastBackground, t,)!,
      lunchBackground: Color.lerp(lunchBackground, other.lunchBackground, t)!,
      dinnerBackground: Color.lerp(dinnerBackground, other.dinnerBackground, t,)!,
      breakfast: Color.lerp(breakfast, other.breakfast, t)!,
      lunch: Color.lerp(lunch, other.lunch, t)!,
      dinner: Color.lerp(dinner, other.dinner, t)!,
    );
  }

  @override
  RecipeCategoryColor copyWith({
    Color? breakfastBackground,
    Color? lunchBackground,
    Color? dinnerBackground,
    Color? breakfast,
    Color? lunch,
    Color? dinner,
  }) {
    return RecipeCategoryColor(
      breakfastBackground: breakfastBackground ?? this.breakfastBackground,
      lunchBackground: lunchBackground ?? this.lunchBackground,
      dinnerBackground: dinnerBackground ?? this.dinnerBackground,
      breakfast: breakfast ?? this.breakfast,
      lunch: lunch ?? this.lunch,
      dinner: dinner ?? this.dinner,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RecipeCategoryColor &&
          runtimeType == other.runtimeType &&
          breakfastBackground == other.breakfastBackground &&
          lunchBackground == other.lunchBackground &&
          dinnerBackground == other.dinnerBackground &&
          breakfast == other.breakfast &&
          lunch == other.lunch &&
          dinner == other.dinner;

  @override
  int get hashCode =>
      breakfastBackground.hashCode ^
      lunchBackground.hashCode ^
      dinnerBackground.hashCode ^
      breakfast.hashCode ^
      lunch.hashCode ^
      dinner.hashCode;
}

extension RecipeCategoryColorContextExtension on BuildContext {
  RecipeCategoryColor get recipeCategoryColor =>
      Theme.of(this).recipeCategoryColor;
}

extension RecipeCategoryColorThemeExtension on ThemeData {
  RecipeCategoryColor get recipeCategoryColor {
    final extension = this.extension<RecipeCategoryColor>();
    assert(extension != null, 'RecipeCategoryColor not found in ThemeData');
    return extension!;
  }
}

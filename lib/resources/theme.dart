part of 'resources.dart';

ThemeData get lightTheme =>
    _getThemeData(_lightColorScheme, recipeCategoryColor);

ThemeData _getThemeData(
  ColorScheme colorScheme,
  RecipeCategoryColor recipeCategoryColor,
) => ThemeData(
  useMaterial3: true,
  fontFamily: FontFamily.sFPro,
  colorScheme: colorScheme,
  brightness: colorScheme.brightness,
  scaffoldBackgroundColor: colorScheme.surface,
  primaryColor: colorScheme.primary,
  extensions: {recipeCategoryColor},
  canvasColor: colorScheme.surface,
  indicatorColor: colorScheme.primary,
  visualDensity: VisualDensity.standard,
  textTheme: _textTheme(colorScheme),
  tabBarTheme: TabBarThemeData(indicatorColor: colorScheme.primary),
  filledButtonTheme: _filledButtonThemeData(colorScheme),
  checkboxTheme: _checkBoxThemeData(colorScheme),
  dividerTheme: DividerThemeData(
    color: colorScheme.outline,
    space: 1,
    thickness: 1,
  ),
);

ColorScheme get _lightColorScheme => ColorScheme(
  brightness: Brightness.light,
  primary: Color(0xFF41A755),
  primaryContainer: Color(0xFF62C78F),
  onPrimary: Color(0xFFFFFFFF),
  secondary: Color(0xFFE6F6ED),
  secondaryContainer: Color(0xFFF5F7FA),
  onSecondary: Color(0xFF41A755),
  error: Color(0xFFFF0000),
  onError: Color(0xFFFFFFFF),
  errorContainer: Color(0xFFFEEAEA),
  onErrorContainer: Color(0xFFE53935),
  surface: Color(0xFFF5F7FA),
  onSurface: Color(0xFF0B111E),
  surfaceBright: Color(0xFF000000),
  surfaceDim: Color(0xFF010101),
  surfaceContainer: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFE4E7EC),
  surfaceContainerLowest: Color(0xFFF5F7FA),
onSurfaceVariant: Color(0xFF475467),
  surfaceTint: Color(0xFF667085),
  surfaceContainerHigh: Color(0xFF98A2B3),
  outline: Color(0xFFD0D5DD),
  outlineVariant: Color(0xFFBFE8D0),
  shadow: Color(0xFF000000),
);

RecipeCategoryColor get recipeCategoryColor => RecipeCategoryColor(
  breakfast: Color(0xFF41A755),
  breakfastBackground: Color(0xFFE6F6ED),
  lunch: Color(0xFF3D72D1),
  lunchBackground: Color(0xFFE6F0F8),
  dinner: Color(0xFFFF8C00),
  dinnerBackground: Color(0xFFFFF3E6),
);

TextTheme _textTheme(ColorScheme colorScheme) {
  return TextTheme(
    displayLarge: TextStyle(
      fontSize: 40,
      fontWeight: FontWeight.w700,
      fontFamily: FontFamily.sFPro,
    ),
    displayMedium: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      fontFamily: FontFamily.sFPro,
    ),
    displaySmall: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      fontFamily: FontFamily.sFPro,
    ),
    headlineLarge: TextStyle(
      fontSize: 36,
      fontWeight: FontWeight.w700,
      fontFamily: FontFamily.sFPro,
    ),
    headlineMedium: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      fontFamily: FontFamily.sFPro,
    ),
    headlineSmall: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      fontFamily: FontFamily.sFPro,
    ),
    titleLarge: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      fontFamily: FontFamily.sFPro,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      fontFamily: FontFamily.sFPro,
    ),
    titleSmall: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      fontFamily: FontFamily.sFPro,
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      fontFamily: FontFamily.sFPro,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      fontFamily: FontFamily.sFPro,
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      fontFamily: FontFamily.sFPro,
    ),
    labelLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      fontFamily: FontFamily.sFPro,
    ),
    labelMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      fontFamily: FontFamily.sFPro,
    ),
    labelSmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: colorScheme.onSurfaceVariant,
      fontFamily: FontFamily.sFPro,
    ),
  );
}

FilledButtonThemeData _filledButtonThemeData(ColorScheme colorScheme) {
  return FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
    ),
  );
}

CheckboxThemeData? _checkBoxThemeData(ColorScheme colorScheme) {
  return CheckboxThemeData(
    shape: RoundedRectangleBorder(borderRadius: ShapeBorderRadius.xSmall),
    side: BorderSide(color: colorScheme.surfaceContainerHigh, width: 1.5),

    visualDensity: VisualDensity(
      horizontal: VisualDensity.minimumDensity,
      vertical: VisualDensity.minimumDensity,
    ),
  );
}

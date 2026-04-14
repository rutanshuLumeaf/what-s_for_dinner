part of '../core.dart';

extension Ext on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  double get height => MediaQuery.sizeOf(this).height;

  double get width => MediaQuery.sizeOf(this).width;

  EdgeInsets get padding => MediaQuery.of(this).padding;

  TextTheme get textTheme => Theme.of(this).textTheme;

  NavigatorState get navigator => Navigator.of(this);

  dynamic get args => ModalRoute.of(this)?.settings.arguments;

}

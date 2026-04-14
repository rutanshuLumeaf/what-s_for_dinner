import 'package:flutter/material.dart';

class CommonFunctions{
  static void closeKeyboard() => FocusManager.instance.primaryFocus?.unfocus();

}
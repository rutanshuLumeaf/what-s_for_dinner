
import 'package:flutter/material.dart';
import 'package:whats_for_dinner/resources/resources.dart';

enum DashboardTab {
  home,
  calendar,
  grocery,
  profile,
}

enum RecipeCategory {
  breakfast(label: "Breakfast"),
  lunch(label: "Lunch"),
  dinner(label: "Dinner");

  final String label;

  const RecipeCategory({required this.label});
}


extension RecipeCategoryMapper on RecipeCategory {
  Color background(BuildContext context) {
    final colors = context.recipeCategoryColor;

    switch (this) {
      case RecipeCategory.breakfast:
        return colors.breakfastBackground;
      case RecipeCategory.lunch:
        return colors.lunchBackground;
      case RecipeCategory.dinner:
        return colors.dinnerBackground;
    }
  }

  Color textColor(BuildContext context) {
    final colors = context.recipeCategoryColor;

    switch (this) {
      case RecipeCategory.breakfast:
        return colors.breakfast;
      case RecipeCategory.lunch:
        return colors.lunch;
      case RecipeCategory.dinner:
        return colors.dinner;
    }
  }
}
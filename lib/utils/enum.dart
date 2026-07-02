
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

enum DateSelectionTab {
  singleDate(label:  "Single Date"),
  multipleDates(label:  "Multiple Dates"),
  dateRange(label: "Date Range");

  final String label;
  const DateSelectionTab({required this.label});
}


enum IngredientUnit {
  kg(label: 'kg (Kilogram)'),
  g(label: 'g (Gram)'),
  mg(label: 'mg (Milligram)'),
  ltr(label: 'ltr (Liter)'),
  ml(label: 'ml (Milliliter)'),
  tsp(label: 'tsp (Teaspoon)'),
  tbsp(label: 'tbsp (Tablespoon)'),
  cup(label: 'cup (Cup)'),
  pc(label: 'pc (Piece)'),
  nos(label: 'nos (Numbers)'),
  slice(label: 'slice (Slice)'),
  clove(label: 'clove (Clove)'),
  pinch(label: 'pinch (Pinch)'),
  dash(label: 'dash (Dash)'),
  oz(label: 'oz (Ounce)'),
  lb(label: 'lb (Pound)'),
  handful(label: 'handful (Handful)');

  final String label;

  const IngredientUnit({required this.label});
  @override
  String toString() => label;



  static IngredientUnit? fromLabel(String? label) {
    if (label == null) return null;

    try {
      return IngredientUnit.values
          .firstWhere((e) => e.label == label);
    } catch (_) {
      return null;
    }
  }
}
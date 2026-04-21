part of '../recipe.dart';

final class CreateRecipeProvider extends BaseProvider {
  CreateRecipeProvider({required super.context});

  final List<String> categories = [
    'Breakfast',
    'Lunch',
    'Dinner',
    'Snack',
  ];

  String? selectedCategory;
  XFile? selectedImage;

  void selectCategory(String? value) {
    selectedCategory = value;
    notifyListeners();
  }

  void removeImage() {
    selectedImage = null;
    notifyListeners();
  }

  void onImageSelected(XFile file) {
    selectedImage = file;
    notifyListeners();
  }
}
part of 'create_recipe.dart';

final class CreateRecipeProvider extends BaseProvider {
  CreateRecipeProvider({required super.context});

  final TextEditingController recipeNameController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController servingSizeController = TextEditingController();
  final TextEditingController keywordsController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final List<String> categories = ['Breakfast', 'Lunch', 'Dinner', 'Snack'];

  String? selectedCategory;
  XFile? selectedImage;
  var ingredients = <IngredientModel>[];

  String? ingredientsError;
  String? imageError;

  void selectCategory(String? value) {
    selectedCategory = value;
    notifyListeners();
  }

  void openImagePicker() {
    ImageUploadBottomSheet.show(
      context,
      onImageSelected: (file) => onImageSelected(file),
    );
  }

  void removeImage() {
    selectedImage = null;
    imageError = null;
    notifyListeners();
  }

  void onImageSelected(XFile file) {
    selectedImage = file;
    imageError = null;
    notifyListeners();
  }

  Future<void> addIngredient() async {
    final result = await context.navigator.pushNamed(
      AddIngredientScreen.routeName,
    );
    if (result is IngredientModel) {
      ingredients = [...ingredients, result];
      ingredientsError = null;
      notifyListeners();
    }
  }

  Future<void> editIngredient(int index) async {
    final result = await context.navigator.pushNamed(
      AddIngredientScreen.routeName,
      arguments: ingredients[index],
    );
    if (result is IngredientModel) {
      ingredients = [
        ...ingredients.sublist(0, index),
        result,
        ...ingredients.sublist(index + 1),
      ];
      notifyListeners();
    }
  }

  void removeIngredient(int index) {
    ingredients = [
      ...ingredients.sublist(0, index),
      ...ingredients.sublist(index + 1),
    ];
    notifyListeners();
  }

  void save() {
    final isFormValid = formKey.currentState?.validate() ?? false;

    ingredientsError =
    ingredients.isEmpty ? "Please add at least one ingredient" : null;
    imageError =
    selectedImage == null ? "Please upload a recipe image" : null;

    notifyListeners();

    if (isFormValid && ingredientsError == null && imageError == null) {
      context.navigator.pop();
    }
  }

  @override
  void dispose() {
    recipeNameController.dispose();
    categoryController.dispose();
    servingSizeController.dispose();
    keywordsController.dispose();
    super.dispose();
  }
}
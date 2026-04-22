part of 'add_ingredient.dart';

class IngredientModel {
  final String name;
  final String quantity;
  final String unit;
  final String notes;

  const IngredientModel({
    required this.name,
    required this.quantity,
    required this.unit,
    required this.notes,
  });

  IngredientModel copyWith({
    String? name,
    String? quantity,
    String? unit,
    String? notes,
  }) {
    return IngredientModel(
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      notes: notes ?? this.notes,
    );
  }
}

final class AddIngredientProvider extends BaseProvider {
  AddIngredientProvider({
    required super.context,
    IngredientModel? existing,
  }) {
    if (existing != null) {
      ingredientNameController.text = existing.name;
      quantityController.text = existing.quantity;
      selectedCategory = existing.unit;
      notesController.text = existing.notes;
    }
  }

  final TextEditingController ingredientNameController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController unitController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    ingredientNameController.dispose();
    quantityController.dispose();
    unitController.dispose();
    notesController.dispose();
    super.dispose();
  }

  final List<String> categories = [
    'kg (Kilogram)',
    'g (Gram)',
    'mg (Milligram)',
    'ltr (Liter)',
    'ml (Milliliter)',
    'tsp (Teaspoon)',
    'tbsp (Tablespoon)',
    'cup (Cup)',
    'pc (Piece)',
    'nos (Numbers)',
    'slice (Slice)',
    'clove (Clove)',
    'pinch (Pinch)',
    'dash (Dash)',
    'oz (Ounce)',
    'lb (Pound)',
    'handful (Handful)',
  ];

  String? selectedCategory;

  void selectCategory(String? value) {
    selectedCategory = value;
    notifyListeners();
  }

  void save() {
    if (formKey.currentState?.validate() ?? false) {
      final ingredient = IngredientModel(
        name: ingredientNameController.text.trim(),
        quantity: quantityController.text.trim(),
        unit: selectedCategory ?? '',
        notes: notesController.text.trim(),
      );
      context.navigator.pop(ingredient);
    }
  }
}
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
  }) : _existing = existing;

  final IngredientModel? _existing;

  final TextEditingController ingredientNameController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController notesController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final List<IngredientUnit> units = IngredientUnit.values;

  IngredientUnit? selectedUnit;

  @override
  void initState() {
    if (_existing == null) return;
    ingredientNameController.text = _existing.name;
    quantityController.text = _existing.quantity;
    selectedUnit = IngredientUnit.fromLabel(_existing.unit);
    notesController.text = _existing.notes;
  }

  void selectUnit(IngredientUnit? value) {
    selectedUnit = value;
    notifyListeners();
  }

  void save() {
    if (formKey.currentState?.validate() ?? false) {
      final ingredient = IngredientModel(
        name: ingredientNameController.text.trim(),
        quantity: quantityController.text.trim(),
        unit: selectedUnit?.label ?? '',
        notes: notesController.text.trim(),
      );

      context.navigator.pop(ingredient);
    }
  }

  @override
  void dispose() {
    ingredientNameController.dispose();
    quantityController.dispose();
    notesController.dispose();
    super.dispose();
  }
}
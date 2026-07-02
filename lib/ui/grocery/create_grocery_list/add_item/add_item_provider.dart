part of 'add_item.dart';

class AddItemArgs {
  final GroceryItem? existingItem;
  final void Function(GroceryItem item) onSave;

  const AddItemArgs({
    this.existingItem,
    required this.onSave,
  });
}

final class AddItemProvider extends BaseProvider {
  AddItemProvider({required super.context, required AddItemArgs? args})
      : _args = args;

  final AddItemArgs? _args;

  @override
  void initState() {
    final item = _args?.existingItem;
    if (item == null) return;
    itemNameController.text = item.name;
    quantityController.text = item.quantity;
    selectedUnit = item.unit;
  }


  bool get isEditMode => _args?.existingItem != null;

  final TextEditingController itemNameController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  IngredientUnit? selectedUnit;
  final List<IngredientUnit> _units = IngredientUnit.values;
  List<IngredientUnit> get units => _units;

  void selectUnit(IngredientUnit? value) {
    selectedUnit = value;
    notifyListeners();
  }

  void onSubmit() {
    if (!(formKey.currentState?.validate() ?? false)) return;

    final item = GroceryItem(
      id: _args?.existingItem?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      name: itemNameController.text.trim(),
      quantity: quantityController.text.trim(),
      unit: selectedUnit!,
    );

    _args?.onSave(item);
    context.navigator.pop();
  }

  @override
  void dispose() {
    itemNameController.dispose();
    quantityController.dispose();
    super.dispose();
  }
}
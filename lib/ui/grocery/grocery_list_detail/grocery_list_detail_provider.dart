part of 'grocery_list_detail.dart';

class GroceryItem {
  final String name;
  final String quantity;
  final bool isDone;

  const GroceryItem({
    required this.name,
    required this.quantity,
    this.isDone = false,
  });

  GroceryItem copyWith({bool? isDone}) {
    return GroceryItem(
      name: name,
      quantity: quantity,
      isDone: isDone ?? this.isDone,
    );
  }
}

final class GroceryListDetailProvider extends BaseProvider {
  GroceryListDetailProvider({required super.context}) {
    items = [
      const GroceryItem(name: 'Onion', quantity: '1kg', isDone: true),
      const GroceryItem(name: 'Paneer', quantity: '700g', isDone: false),
      const GroceryItem(name: 'Tomato', quantity: '500g', isDone: false),
      const GroceryItem(name: 'Potato', quantity: '2kg', isDone: true),
      const GroceryItem(name: 'Milk', quantity: '2L', isDone: false),
      const GroceryItem(name: 'Butter', quantity: '200g', isDone: false),
      const GroceryItem(name: 'Bread', quantity: '1 loaf', isDone: true),
      const GroceryItem(name: 'Rice', quantity: '5kg', isDone: false),
      const GroceryItem(name: 'Dal', quantity: '1kg', isDone: false),
      const GroceryItem(name: 'Oil', quantity: '1L', isDone: true),
    ];
  }

  late List<GroceryItem> items;

  int get totalItems => items.length;

  int get doneCount => items.where((e) => e.isDone).length;

  bool get isAllSelected => items.isNotEmpty && items.every((e) => e.isDone);

  void onSelectAll() {
    CommonBottomSheet.show(
      context,
      icon: Assets.json.itemPurchased.lottie(height: 80),
      title: "All items purchased! ",
      description: "You’ve completed your grocery list successfully.",
      cancelLabel: "Close",
      confirmLabel: "Done",
    );
  }

  void toggleItem(int index) {
    final item = items[index];
    items = [
      ...items.sublist(0, index),
      item.copyWith(isDone: !item.isDone),
      ...items.sublist(index + 1),
    ];
    notifyListeners();
    if (isAllSelected) onSelectAll();
  }

  void toggleSelectAll(bool newValue) {
    items = [...items.map((e) => e.copyWith(isDone: newValue))];
    notifyListeners();
    if (isAllSelected) onSelectAll();
  }

}
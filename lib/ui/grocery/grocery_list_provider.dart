part of 'grocery.dart';

class GroceryModel {
  final String name;
  final String date;
  final int people;
  final int totalItems;
  final int completed;

  GroceryModel({
    required this.name,
    required this.date,
    required this.people,
    required this.totalItems,
    required this.completed,
  });
}

final class GroceryListProvider extends BaseProvider {
  GroceryListProvider({required super.context});

  @override
  void initState() {
    _init();
    super.initState();
  }

  final List<GroceryModel> groceries = [];


  void _init() {
    groceries.addAll([
      GroceryModel(
        name: "Weekly Shopping",
        date: "Jan 1 - Jan 7",
        people: 4,
        totalItems: 20,
        completed: 7,
      ),
      GroceryModel(
        name: "Party Prep",
        date: "Jan 3",
        people: 10,
        totalItems: 35,
        completed: 10,
      ),
      GroceryModel(
        name: "Office Snacks",
        date: "Jan 5",
        people: 6,
        totalItems: 15,
        completed: 5,
      ),
    ]);
  }
}
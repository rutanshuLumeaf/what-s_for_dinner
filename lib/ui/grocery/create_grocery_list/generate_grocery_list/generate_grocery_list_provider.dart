part of 'generate_grocery_list.dart';

class GroceryItem {
  final String id;
  String name;
  String quantity;
  IngredientUnit unit;

  GroceryItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.unit,
  });

  GroceryItem copyWith({
    String? name,
    String? quantity,
    IngredientUnit? unit,
  }) {
    return GroceryItem(
      id: id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
    );
  }
}
final class GenerateGroceryListProvider extends BaseProvider {
  GenerateGroceryListProvider({
    required super.context,
    required GroceryListArgs? args,
  }) : _args = args;

  final GroceryListArgs? _args;

  @override
  void initState() {
    _initFromArgs(_args);
  }

  void _initFromArgs(GroceryListArgs? args) {
    if (args == null) return;
    selectionTab = args.selectionTab;
    markedDays = List.of(args.markedDays);
    periodStart = args.periodStart;
    periodEnd = args.periodEnd;
  }


  final TextEditingController groceryListNameController = TextEditingController();
  final TextEditingController servingSizeController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  DateSelectionTab selectionTab = DateSelectionTab.singleDate;
  List<DateTime> markedDays = [];
  DateTime? periodStart;
  DateTime? periodEnd;

  bool isGenerated = false;
  bool showItemsError = false;


  final List<GroceryItem> _items = [];
  List<GroceryItem> get items => List.unmodifiable(_items);

  String get singleDateLabel =>
      markedDays.isNotEmpty
          ? DateFormat('d MMM, yyyy').format(markedDays.first)
          : '—';

  String get rangeDateLabel {
    if (periodStart != null && periodEnd != null) {
      return 'From ${DateFormat('d MMM').format(periodStart!)} '
          'To ${DateFormat('d MMM').format(periodEnd!)}';
    } else if (periodStart != null) {
      return 'From ${DateFormat('d MMM').format(periodStart!)}';
    }
    return '—';
  }

  String get multiDatePreviewLabel {
    if (markedDays.isEmpty) return '';
    if (markedDays.length == 1) {
      return DateFormat('d MMM, yyyy').format(sortedMarkedDays.first);
    }
    final preview = sortedMarkedDays
        .take(3)
        .map((d) => DateFormat('d MMM').format(d))
        .join(', ');
    return markedDays.length > 3 ? '$preview ...' : preview;
  }

  bool get isMultiSingleSelection => markedDays.length == 1;

  String get generatedDateLabel => switch (selectionTab) {
    DateSelectionTab.singleDate    => singleDateLabel,
    DateSelectionTab.dateRange     => rangeDateLabel,
    DateSelectionTab.multipleDates => multiDatePreviewLabel,
  };

  String get groceryListName => groceryListNameController.text.trim();
  String get servingSize => servingSizeController.text.trim();

  List<DateTime> get sortedMarkedDays =>
      [...markedDays]..sort((a, b) => a.compareTo(b));

  Map<String, List<DateTime>> get datesGroupedByMonth {
    final Map<String, List<DateTime>> grouped = {};
    for (final d in sortedMarkedDays) {
      final key = DateFormat('MMMM yyyy').format(d);
      grouped.putIfAbsent(key, () => []).add(d);
    }
    return grouped;
  }

  void onSubmit() {
    if (formKey.currentState!.validate()) {
      isGenerated = true;
      notifyListeners();
    }
  }


  void saveList() {
    if (_items.isEmpty) {
      showItemsError = true;
      notifyListeners();
      return;
    }
    context.showSuccessMessage(title: "Grocery List generated successfully");
    context.navigator.pushNamedAndRemoveUntil(
      DashboardScreen.routeName,
          (route) => false,
    );
  }


  void addItem(GroceryItem item) {
    _items.add(item);
    showItemsError = false;
    notifyListeners();
  }

  void updateItem(GroceryItem updated) {
    final index = _items.indexWhere((e) => e.id == updated.id);
    if (index != -1) {
      _items[index] = updated;
      notifyListeners();
    }
  }

  void openAddItemScreen() {
    context.navigator.pushNamed(
      AddItemScreen.routeName,
      arguments: AddItemArgs(
        onSave: (item) => addItem(item),
      ),
    );
  }

  void openEditItemScreen(GroceryItem item) {
    context.navigator.pushNamed(
      AddItemScreen.routeName,
      arguments: AddItemArgs(
        existingItem: item,
        onSave: (updated) => updateItem(updated),
      ),
    );
  }

  void openSelectedDatesSheet() {
    SelectedDatesBottomSheet.show(context, dates: sortedMarkedDays);
  }

  @override
  void dispose() {
    groceryListNameController.dispose();
    servingSizeController.dispose();
    super.dispose();
  }
}

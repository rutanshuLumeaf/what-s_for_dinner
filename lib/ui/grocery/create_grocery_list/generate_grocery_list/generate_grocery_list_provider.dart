part of 'generate_grocery_list.dart';

final class GenerateGroceryListProvider extends BaseProvider {
  GenerateGroceryListProvider({
    required super.context,
    required GroceryListArgs? args,
  }) {
    _initFromArgs(args);
  }

  final TextEditingController groceryListNameController = TextEditingController();
  final TextEditingController servingSizeController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  DateSelectionTab selectionTab = DateSelectionTab.singleDate;
  List<DateTime> markedDays = [];
  DateTime? periodStart;
  DateTime? periodEnd;

  bool isGenerated = false;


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

  void _initFromArgs(GroceryListArgs? args) {
    if (args == null) return;
    selectionTab = args.selectionTab;
    markedDays = List.of(args.markedDays);
    periodStart = args.periodStart;
    periodEnd = args.periodEnd;
  }

  void validateForm() {
    if (formKey.currentState!.validate()) {
      isGenerated = true;
      notifyListeners();
    }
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
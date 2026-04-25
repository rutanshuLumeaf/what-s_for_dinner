part of 'select_date.dart';

final class SelectDateProvider extends BaseProvider {
  SelectDateProvider({required super.context});

  @override
  void initState() {
    activeMonth = DateTime.now();
  }

  late DateTime activeMonth;
  DateTime? periodStart;
  DateTime? periodEnd;
  final List<DateTime> markedDays = [];
  DateSelectionTab currentDateSelectionTab = DateSelectionTab.singleDate;

  bool _showSelectionError = false;
  bool get showSelectionError => _showSelectionError;


  bool get hasValidSelection => switch (currentDateSelectionTab) {
    DateSelectionTab.singleDate    => markedDays.isNotEmpty,
    DateSelectionTab.multipleDates => markedDays.isNotEmpty,
    DateSelectionTab.dateRange     => periodStart != null && periodEnd != null,
  };


  void switchMode(DateSelectionTab incoming) {
    if (currentDateSelectionTab == incoming) return;
    currentDateSelectionTab = incoming;
    markedDays.clear();
    periodStart = null;
    periodEnd = null;
    _showSelectionError = false;
    notifyListeners();
  }

  void selectTab(DateSelectionTab tab) => switchMode(tab);

  void shiftFocusedMonth(DateTime newMonth) {
    activeMonth = newMonth;
    notifyListeners();
  }

  void handleDayTap(DateTime tappedDay) {
    _showSelectionError = false;
    switch (currentDateSelectionTab) {
      case DateSelectionTab.singleDate:
        markedDays
          ..clear()
          ..add(tappedDay);
        activeMonth = tappedDay;

      case DateSelectionTab.multipleDates:
        final alreadyPicked =
        markedDays.any((d) => DateUtils.isSameDay(d, tappedDay));
        if (alreadyPicked) {
          markedDays.removeWhere((d) => DateUtils.isSameDay(d, tappedDay));
        } else {
          markedDays.add(tappedDay);
        }
        activeMonth = tappedDay;

      case DateSelectionTab.dateRange:
        if (periodStart == null || (periodStart != null && periodEnd != null)) {
          periodStart = tappedDay;
          periodEnd = null;
          markedDays.clear();
        } else {
          if (tappedDay.isBefore(periodStart!)) {
            periodEnd = periodStart;
            periodStart = tappedDay;
          } else {
            periodEnd = tappedDay;
          }
          markedDays.clear();
          DateTime cursor = periodStart!;
          while (!cursor.isAfter(periodEnd!)) {
            markedDays.add(cursor);
            cursor = cursor.add(const Duration(days: 1));
          }
        }
        activeMonth = tappedDay;
    }
    notifyListeners();
  }

  void applyRange(DateTime? start, DateTime? end, DateTime focusedMonth) {
    periodStart = start;
    periodEnd = end;
    activeMonth = focusedMonth;
    markedDays.clear();
    if (start != null && end != null) {
      DateTime cursor = start;
      while (!cursor.isAfter(end)) {
        markedDays.add(cursor);
        cursor = cursor.add(const Duration(days: 1));
      }
    }
    notifyListeners();
  }

  void proceed() {
    if (!hasValidSelection) {
      _showSelectionError = true;
      notifyListeners();
      return;
    }
    _showSelectionError = false;
    context.navigator.pushNamed(
      GenerateGroceryListScreen.routeName,
      arguments: GroceryListArgs(
        selectionTab: currentDateSelectionTab,
        markedDays: List.unmodifiable(markedDays),
        periodStart: periodStart,
        periodEnd: periodEnd,
      ),
    );
  }
}

class GroceryListArgs {
  final DateSelectionTab selectionTab;
  final List<DateTime> markedDays;
  final DateTime? periodStart;
  final DateTime? periodEnd;

  const GroceryListArgs({
    required this.selectionTab,
    required this.markedDays,
    this.periodStart,
    this.periodEnd,
  });
}
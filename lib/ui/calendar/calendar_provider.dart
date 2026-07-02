part of 'calendar.dart';

final class CalendarProvider extends BaseProvider {
  CalendarProvider({required super.context});

  late DateTime focusedDay;
  late DateTime selectedDay;

  final List<String> weekDays = ["S", "M", "T", "W", "T", "F", "S"];

  final Map<DateTime, List<RecipeCategory>> mealMap = {};

  @override
  void initState() {
    focusedDay = DateTime.now();
    selectedDay = DateTime.now();
    _generateRandomMeals();
  }

  void onDaySelected(DateTime selected, DateTime focused) {
    selectedDay = selected;
    // If tapped day belongs to a different month, jump focusedDay to that month
    if (selected.month != focused.month || selected.year != focused.year) {
      focusedDay = DateTime(selected.year, selected.month, 1);
    } else {
      focusedDay = focused;
    }
    notifyListeners();
  }

  void showAddMealBottomSheet() {
    _AddMealBottomSheet.show(context, recipes: recipes);
  }
  void onPageChanged(DateTime focused) {
    focusedDay = focused;
    notifyListeners();
  }

  void _generateRandomMeals() {
    final random = DateTime.now().millisecondsSinceEpoch;

    final days = List.generate(3, (i) {
      final day = (random ~/ (i + 1)) % 28 + 1;
      return DateTime.utc(focusedDay.year, focusedDay.month, day);
    });

    for (final date in days) {
      mealMap[date] = [
        RecipeCategory.breakfast,
        RecipeCategory.lunch,
        RecipeCategory.dinner,
      ];
    }
  }

  List<RecipeCategory> getMealsForDate(DateTime date) {
    final key = DateTime.utc(date.year, date.month, date.day);
    return mealMap[key] ?? [];
  }

  String get selectedDateLabel {
    return "${selectedDay.day} ${_monthName(selectedDay.month)} ${selectedDay.year}";
  }

  String _monthName(int month) {
    const months = [
      "January", "February", "March", "April", "May", "June",
      "July", "August", "September", "October", "November", "December"
    ];
    return months[month - 1];
  }

  final List<RecipeModel> recipes = [
    // RecipeModel(
    //   id: '1',
    //   name: 'Avocado Toast with Eggs',
    //   category: RecipeCategory.breakfast,
    //   kcal: 320,
    //   items: 5,
    //   people: 2,
    //   minutes: 15,
    //   imageUrl: 'https://res.cloudinary.com/dzz94crx8/image/upload/v1776428624/What%27s%20for%20dinner/food.png',
    // ),
    // RecipeModel(
    //   id: '2',
    //   name: 'BBQ Chicken Pizza',
    //   category: RecipeCategory.lunch,
    //   kcal: 540,
    //   items: 8,
    //   people: 4,
    //   minutes: 35,
    //   imageUrl: 'https://res.cloudinary.com/dzz94crx8/image/upload/v1776417162/What%27s%20for%20dinner/pizza.jpg',
    // ),
    // RecipeModel(
    //   id: '3',
    //   name: 'Grilled Salmon Bowl',
    //   category: RecipeCategory.dinner,
    //   kcal: 480,
    //   items: 6,
    //   people: 2,
    //   minutes: 25,
    //   imageUrl: 'https://res.cloudinary.com/dzz94crx8/image/upload/v1776428624/What%27s%20for%20dinner/food.png',
    // ),
    // RecipeModel(
    //   id: '4',
    //   name: 'Greek Yogurt Parfait',
    //   category: RecipeCategory.breakfast,
    //   kcal: 210,
    //   items: 4,
    //   people: 1,
    //   minutes: 10,
    //   imageUrl: 'https://res.cloudinary.com/dzz94crx8/image/upload/v1776428624/What%27s%20for%20dinner/food.png',
    // ),
    // RecipeModel(
    //   id: '5',
    //   name: 'Spaghetti Bolognese',
    //   category: RecipeCategory.dinner,
    //   kcal: 620,
    //   items: 9,
    //   people: 4,
    //   minutes: 45,
    //   imageUrl: 'https://res.cloudinary.com/dzz94crx8/image/upload/v1776428624/What%27s%20for%20dinner/food.png',
    // ),
    // RecipeModel(
    //   id: '6',
    //   name: 'Caesar Salad',
    //   category: RecipeCategory.lunch,
    //   kcal: 290,
    //   items: 5,
    //   people: 2,
    //   minutes: 15,
    //   imageUrl: 'https://res.cloudinary.com/dzz94crx8/image/upload/v1776428624/What%27s%20for%20dinner/food.png',
    // ),
  ];
}
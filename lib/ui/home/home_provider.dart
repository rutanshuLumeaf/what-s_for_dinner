part of 'home.dart';

final class HomeProvider extends BaseProvider {
  HomeProvider({required super.context});

  final List<RecipeModel> recipes = [
    RecipeModel(
      id: '1',
      name: 'Avocado Toast with Eggs',
      category: RecipeCategory.breakfast,
      kcal: 320,
      items: 5,
      people: 2,
      minutes: 15,
      imageUrl: 'https://res.cloudinary.com/dzz94crx8/image/upload/v1776428624/What%27s%20for%20dinner/food.png',
    ),
    RecipeModel(
      id: '2',
      name: 'BBQ Chicken Pizza',
      category: RecipeCategory.lunch,
      kcal: 540,
      items: 8,
      people: 4,
      minutes: 35,
      imageUrl: 'https://res.cloudinary.com/dzz94crx8/image/upload/v1776417162/What%27s%20for%20dinner/pizza.jpg',
    ),
    RecipeModel(
      id: '3',
      name: 'Grilled Salmon Bowl',
      category: RecipeCategory.dinner,
      kcal: 480,
      items: 6,
      people: 2,
      minutes: 25,
      imageUrl: 'https://res.cloudinary.com/dzz94crx8/image/upload/v1776428624/What%27s%20for%20dinner/food.png',
    ),
    RecipeModel(
      id: '4',
      name: 'Greek Yogurt Parfait',
      category: RecipeCategory.breakfast,
      kcal: 210,
      items: 4,
      people: 1,
      minutes: 10,
      imageUrl: 'https://res.cloudinary.com/dzz94crx8/image/upload/v1776428624/What%27s%20for%20dinner/food.png',
    ),
    RecipeModel(
      id: '5',
      name: 'Spaghetti Bolognese',
      category: RecipeCategory.dinner,
      kcal: 620,
      items: 9,
      people: 4,
      minutes: 45,
      imageUrl: 'https://res.cloudinary.com/dzz94crx8/image/upload/v1776428624/What%27s%20for%20dinner/food.png',
    ),
    RecipeModel(
      id: '6',
      name: 'Caesar Salad',
      category: RecipeCategory.lunch,
      kcal: 290,
      items: 5,
      people: 2,
      minutes: 15,
      imageUrl: 'https://res.cloudinary.com/dzz94crx8/image/upload/v1776428624/What%27s%20for%20dinner/food.png',
    ),
  ];

}
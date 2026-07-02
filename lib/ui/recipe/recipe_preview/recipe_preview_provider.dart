part of 'recipe_preview.dart';

class IngredientItem {
  const IngredientItem({required this.name, required this.quantity});
  final String name;
  final String quantity;
}

final class RecipePreviewProvider extends BaseProvider {
  RecipePreviewProvider({required super.context});

  final List<String> keywords = [
    'Italian',
    'Quick',
    'Vegetarian',
    'Healthy',
    'Family Favorite',
    'High Protein',
  ];

  final List<IngredientItem> ingredients = const [
    IngredientItem(name: 'Avocado',      quantity: '1 large'),
    IngredientItem(name: 'Eggs',         quantity: '2'),
    IngredientItem(name: 'Bread Slices', quantity: '2'),
    IngredientItem(name: 'Olive Oil',    quantity: '1 tbsp'),
    IngredientItem(name: 'Salt',         quantity: '½ tsp'),
    IngredientItem(name: 'Black Pepper', quantity: '¼ tsp'),
    IngredientItem(name: 'Lemon Juice',  quantity: '1 tsp'),
    IngredientItem(name: 'Chili Flakes', quantity: '¼ tsp'),
  ];

}

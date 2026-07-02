
import 'package:whats_for_dinner/utils/enum.dart';

class RecipeModel {
  final String id;
  final String name;
  final RecipeCategory category;
  final int kcal;
  final int items;
  final int people;
  final int minutes;
  final String imageUrl;

  const RecipeModel({
    required this.id,
    required this.name,
    required this.category,
    required this.kcal,
    required this.items,
    required this.people,
    required this.minutes,
    required this.imageUrl,
  });
}
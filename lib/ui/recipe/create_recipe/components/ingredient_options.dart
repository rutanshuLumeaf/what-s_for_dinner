part of '../create_recipe.dart';


class IngredientOptions extends StatelessWidget {
  const IngredientOptions({super.key,
    required this.onEdit,
    required this.onDelete,
  });

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PopUpMenuItem(
          title: "Edit Ingredient",
          icon: Assets.icons.recipe.icEdit.path,
          onTap: () {
            context.navigator.pop();
            onEdit();
          },
        ),
        PopUpMenuItem(
          title: "Delete Ingredient",
          icon: Assets.icons.home.icDelete.path,
          isDelete: true,
          onTap: () {
            context.navigator.pop();
            onDelete();
          },
        ),
      ],
    );
  }
}

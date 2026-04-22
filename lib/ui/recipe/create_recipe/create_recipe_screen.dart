part of 'create_recipe.dart';


class CreateRecipeScreen extends StatelessWidget {
  static const String routeName = '/create_recipe';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<CreateRecipeProvider>(
      create: (context) => CreateRecipeProvider(context: context),
      child: const CreateRecipeScreen(),
    );
  }

  const CreateRecipeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CreateRecipeProvider>();

    final categories = context.select<CreateRecipeProvider, List<String>>(
          (value) => value.categories,
    );
    final selectedCategory = context.select<CreateRecipeProvider, String?>(
          (value) => value.selectedCategory,
    );
    final selectedImage = context.select<CreateRecipeProvider, XFile?>(
          (value) => value.selectedImage,
    );
    // ✦ reactive error strings
    final ingredientsError = context.select<CreateRecipeProvider, String?>(
          (value) => value.ingredientsError,
    );
    final imageError = context.select<CreateRecipeProvider, String?>(
          (value) => value.imageError,
    );

    return GradientScaffold(
      appBar: GradientAppBar(title: "Create Recipe"),
      bottomNavigationBar: const _BottomBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: Spacing.normal,
          vertical: Spacing.medium,
        ),
        child: Form(
          key: provider.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppInputField(
                labelText: "Meal Name",
                hintText: "Enter recipe name",
                controller: provider.recipeNameController,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Recipe name is required";
                  }
                  return null;
                },
              ),

              const Gap(Spacing.normal),

              AppDropdownField<String>(
                labelText: "Category",
                hintText: "Please select a category",
                selectedValue: selectedCategory,
                valueListenable: ValueNotifier(selectedCategory),
                items: categories
                    .map(
                      (item) => DropdownItem<String>(
                    value: item,
                    height: 32,
                    child: Text(
                      item,
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.onSurface,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
                    .toList(),
                onChanged: (value) => provider.selectCategory(value),
                validator: (value) {
                  if (value == null) {
                    return "Category is required";
                  }
                  return null;
                },
              ),

              const Gap(Spacing.normal),

              AppInputField(
                labelText: "Serving Size",
                hintText: "Enter number",
                keyboardType: TextInputType.number,
                controller: provider.servingSizeController,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Serving size is required";
                  }
                  return null;
                },
              ),

              const Gap(Spacing.normal),

              const _Ingredients(),

              if (ingredientsError != null) ...[
                const Gap(Spacing.xSmall),
                Padding(
                  padding: const EdgeInsets.only(left: Spacing.small),
                  child: Text(
                    ingredientsError,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.error,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],

              const Gap(Spacing.xLarge),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Spacing.medium),
                child: _UploadImage(
                  selectedImage: selectedImage,
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: Colors.transparent,
                      isScrollControlled: true,
                      builder: (ctx) => SizedBox(
                        width: context.width,
                        child: _ImageUploadBottomSheet(
                          onImageSelected: (file) {
                            provider.onImageSelected(file);
                          },
                        ),
                      ),
                    );
                  },
                  onRemove: () => provider.removeImage(),
                ),
              ),

              if (imageError != null) ...[
                const Gap(Spacing.xSmall),
                Padding(
                  padding: const EdgeInsets.only(left: Spacing.small),
                  child: Text(
                    imageError,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.error,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],

              const Gap(Spacing.xLarge),

              AppInputField(
                labelText: "Keywords",
                controller: provider.keywordsController,
                hintText: "Add tags",
                textInputAction: TextInputAction.done,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Keywords are required";
                  }
                  return null;
                },
              ),
              const Gap(Spacing.small),
              Text(
                "(Note: Please avoid using spaces while adding tags.)",
                style: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                  color: context.colorScheme.surfaceTint,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IngredientOptions extends StatelessWidget {
  const _IngredientOptions({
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
          icon: Assets.icons.recipe.icEdit.svg(),
          onTap: () {
            context.navigator.pop();
            onEdit();
          },
        ),
        PopUpMenuItem(
          title: "Delete Ingredient",
          icon: Assets.icons.home.icDelete.svg(),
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



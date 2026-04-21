part of '../recipe.dart';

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

    return GradientScaffold(
      appBar: GradientAppBar(title: "Create Recipe"),
      bottomNavigationBar: const _BottomBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: Spacing.normal,
          vertical: Spacing.medium,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            AppInputField(
              labelText: "Meal Name",
              hintText: "Enter recipe name",
            ),

            const Gap(Spacing.normal),

            AppDropdownField<String>(
              labelText: "Category",
              hintText: "Please select a category",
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
            ),

            const Gap(Spacing.normal),

            AppInputField(
              labelText: "Serving Size",
              hintText: "Enter number",
              keyboardType: TextInputType.number,
            ),

            const Gap(Spacing.normal),

            Text(
              "Ingredients",
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: context.colorScheme.onSurface,
              ),
            ),
            const Gap(Spacing.small),

            Container(
              padding: const EdgeInsets.all(1),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    context.colorScheme.surfaceContainerLowest,
                    context.colorScheme.surfaceContainerLow,
                  ],
                ),
                borderRadius: ShapeBorderRadius.normal,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: Spacing.normal,
                  vertical: Spacing.medium,
                ),
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainer,
                  borderRadius: ShapeBorderRadius.normal,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Assets.icons.recipe.icCarrot.svg(),
                        const Gap(Spacing.small),
                        Expanded(
                          child: Text(
                            "Enter Ingredient name",
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.surfaceTint,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        PopupMenuButton<String>(
                          color: Colors.transparent,
                          elevation: 0,
                          surfaceTintColor: Colors.transparent,
                          padding: EdgeInsets.zero,
                          menuPadding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          popUpAnimationStyle: AnimationStyle(
                            curve: Curves.easeOut,
                            duration: 200.milliseconds,
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: Spacing.normal,
                              vertical: Spacing.small,
                            ),
                            decoration: BoxDecoration(
                              color: context.colorScheme.secondaryContainer,
                              borderRadius: ShapeBorderRadius.medium,
                            ),
                            child: Assets.icons.home.icRecipeCellOptions.svg(),
                          ),
                          itemBuilder: (context) => const [
                            PopupMenuItem<String>(
                              enabled: false,
                              padding: EdgeInsets.zero,
                              child: IntrinsicWidth(
                                child: RecipeOptionsMenu(),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: Spacing.small),
                      child: Divider(
                          color: context.colorScheme.surfaceContainerLow),
                    ),
                    const Gap(Spacing.xSmall),
                    Row(
                      children: [
                        Assets.icons.recipe.icQuantity.svg(),
                        const Gap(Spacing.small),
                        Text(
                          "Enter Quantity + Unit",
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.surfaceTint,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: Spacing.small),
                      child: Divider(
                          color: context.colorScheme.surfaceContainerLow),
                    ),
                    const Gap(Spacing.xSmall),
                    Row(
                      children: [
                        Assets.icons.recipe.icNotes.svg(),
                        const Gap(Spacing.small),
                        Text(
                          "Enter Notes",
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.surfaceTint,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const Gap(Spacing.normal),

            CommonButton.cupertino(
              onTap: () {},
              child: Container(
                width: context.width,
                height: 36,
                decoration: BoxDecoration(
                  color: context.colorScheme.outlineVariant,
                  borderRadius: ShapeBorderRadius.xLarge,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Assets.icons.recipe.icAdd.svg(),
                    const Gap(Spacing.xSmall),
                    Text(
                      "Add Ingredients",
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Gap(Spacing.xLarge),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Spacing.medium),
              child: _UploadImage(
                selectedImage: selectedImage,
                onImageSelected: (file) => provider.onImageSelected(file),
                onRemove: () => provider.removeImage(),
              ),
            ),

            const Gap(Spacing.xLarge),

            AppInputField(
              labelText: "Keywords",
              hintText: "Add tags",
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
    );
  }
}


class _BottomBar extends StatelessWidget {
  const _BottomBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.padding.bottom) +
          const EdgeInsets.all(Spacing.normal),
      child: Row(
        children: [
          Expanded(
            child: FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: context.colorScheme.surfaceContainerLow,
              ),
              child: Text(
                "Cancel",
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.surfaceTint,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          const Gap(Spacing.normal),
          Expanded(
            child: FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(),
              child: Text(
                "Save",
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class _UploadImage extends StatelessWidget {
  const _UploadImage({
    required this.selectedImage,
    required this.onImageSelected,
    required this.onRemove,
  });

  final XFile? selectedImage;
  final void Function(XFile file) onImageSelected;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    if (selectedImage != null) {
      return Stack(
        clipBehavior: Clip.none,
        children: [
          ImagePickerWidget(
            onSelect: onImageSelected,
            child: DashedBorderContainer(
              strokeWidth: 6,
              dashGap: 6,
              strokeHeight: 1,
              borderRadius: Spacing.large,
              padding: EdgeInsets.zero,
              color: context.colorScheme.outline,
              child: ClipRRect(
                borderRadius: ShapeBorderRadius.large,
                child: SizedBox(
                  height: 182,
                  width: double.infinity,
                  child: Image.file(
                    File(selectedImage!.path),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            top: -14,
            right: -14,
            child: CommonButton.cupertino(
              onTap: onRemove,
              child: Container(
                padding: const EdgeInsets.all(Spacing.small),
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainer,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: context.colorScheme.outline,
                  ),
                ),
                child: Assets.icons.recipe.icClose.svg(),
              ),
            ),
          ),
        ],
      );
    }

    return ImagePickerWidget(
      onSelect: onImageSelected,
      child: DashedBorderContainer(
        strokeWidth: 6,
        dashGap: 6,
        borderRadius: Spacing.large,
        padding: EdgeInsets.zero,
        color: context.colorScheme.outline,
        child: ClipRRect(
          borderRadius: ShapeBorderRadius.large,
          child: Container(
            height: 182,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceContainer,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Assets.icons.recipe.icUpload.svg(),
                const Gap(2),
                Text(
                  "Upload Image",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.surfaceTint,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
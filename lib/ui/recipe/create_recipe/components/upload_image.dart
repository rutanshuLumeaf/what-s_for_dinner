part of '../create_recipe.dart';

class UploadImage extends StatelessWidget {
  const UploadImage({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedImage = context.select<CreateRecipeProvider, XFile?>(
          (value) => value.selectedImage,
    );
    final provider = context.read<CreateRecipeProvider>();

    if (selectedImage != null) {
      return Stack(
        clipBehavior: Clip.none,
        children: [
          CommonButton.cupertino(
            onTap: () => provider.openImagePicker(),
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
                    File(selectedImage.path),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: -13,
            right: -13,
            child: CommonButton.cupertino(
              onTap: () => provider.removeImage(),
              child: Container(
                height: 26,
                padding: const EdgeInsets.all(Spacing.small),
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainer,
                  shape: BoxShape.circle,
                  border: Border.all(color: context.colorScheme.outline),
                ),
                child: Assets.icons.recipe.icClose.svg(),
              ),
            ),
          ),
        ],
      );
    }

    return CommonButton.cupertino(
      onTap: () => provider.openImagePicker(),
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

class ImageUploadBottomSheet extends StatelessWidget {
  final void Function(XFile file)? onImageSelected;

  const ImageUploadBottomSheet({super.key, required this.onImageSelected});

  static void show(
      BuildContext context, {
        required void Function(XFile file) onImageSelected,
      }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => SizedBox(
        width: context.width,
        child: ImageUploadBottomSheet(onImageSelected: onImageSelected),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width,
      margin: EdgeInsets.all(Spacing.small) +
          EdgeInsets.only(bottom: context.padding.bottom),
      padding: EdgeInsets.symmetric(
        vertical: Spacing.xSmall,
        horizontal: Spacing.small,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: ShapeBorderRadius.xLarge,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Gap(2),
          Container(
            height: 4,
            width: 60,
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceContainerLow,
              borderRadius: ShapeBorderRadius.small,
            ),
          ),
          const Gap(Spacing.normal),
          ImagePickerWidget(
            fromCamera: true,
            onSelect: (file) {
              context.navigator.pop();
              onImageSelected?.call(file);
            },
            child: _ImageSheetTile(
              icon: Assets.icons.recipe.icCamera.path,
              label: "Take Photo",
            ),
          ),
          const Gap(Spacing.medium),
          ImagePickerWidget(
            onSelect: (file) {
              context.navigator.pop();
              onImageSelected?.call(file);
            },
            child: _ImageSheetTile(
              icon: Assets.icons.recipe.icGallery.path,
              label: "Choose from Gallery",
            ),
          ),
          const Gap(Spacing.xSmall),
        ],
      ),
    );
  }
}

class _ImageSheetTile extends StatelessWidget {
  final String icon;
  final String label;

  const _ImageSheetTile({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Spacing.small),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: ShapeBorderRadius.normal,
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.shadow.withColorOpacity(0.08),
            blurRadius: 17,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(Spacing.medium),
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceContainerLowest,
              borderRadius: ShapeBorderRadius.medium,
              border: Border.all(
                color: context.colorScheme.surfaceContainerLow,
              ),
            ),
            child: SvgPicture.asset(icon),
          ),
          const Gap(Spacing.medium),
          Text(
            label,
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
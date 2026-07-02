part of '../recipe_preview.dart';


class _RecipeImage extends StatelessWidget {
  const _RecipeImage();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.shadow.withColorOpacity(0.12),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        borderRadius: ShapeBorderRadius.normal,
        border: Border.all(color: context.colorScheme.surfaceContainer),
      ),
      child: NetworkImageBuilder(
        width: context.width,
        imageUrl:
        "https://res.cloudinary.com/dzz94crx8/image/upload/v1776849773/What%27s%20for%20dinner/food1.png",
        borderRadius: ShapeBorderRadius.normal,
        boxFit: BoxFit.cover,
      ),
    );
  }
}

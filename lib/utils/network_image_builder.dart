
import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:whats_for_dinner/components/components.dart';
import 'package:whats_for_dinner/core/core.dart';
import 'package:whats_for_dinner/resources/resources.dart';

class NetworkImageBuilder extends StatelessWidget {
  const NetworkImageBuilder({
    super.key,
    required this.imageUrl,
    this.placeholderBuilder,
    this.height,
    this.width,
    this.onPressed,
    this.onLongPressed,
    this.shape,
    this.borderRadius,
    this.boxFit,
    this.filterQuality,
  });

  const NetworkImageBuilder.square({
    super.key,
    required this.imageUrl,
    this.placeholderBuilder,
    this.onPressed,
    this.onLongPressed,
    this.borderRadius,
    this.boxFit,
    this.filterQuality,
    double size = 48,
  }) : height = size,
        width = size,
        shape = BoxShape.rectangle;

  const NetworkImageBuilder.circle({
    super.key,
    required this.imageUrl,
    this.placeholderBuilder,
    this.onPressed,
    this.onLongPressed,
    this.boxFit,
    this.filterQuality,
    double size = 48,
  }) : height = size,
        width = size,
        shape = BoxShape.circle,
        borderRadius = null;

  final String? imageUrl;
  final double? height;
  final double? width;
  final WidgetBuilder? placeholderBuilder;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPressed;
  final BoxShape? shape;
  final BorderRadius? borderRadius;
  final BoxFit? boxFit;
  final FilterQuality? filterQuality;

  @override
  Widget build(BuildContext context) {
    final imageUrl = this.imageUrl ?? "";
    final effectiveShape = shape ?? BoxShape.rectangle;
    final effectiveBorderRadius = effectiveShape == BoxShape.circle
        ? null
        : borderRadius;
    final effectiveShapeBorder = switch (effectiveShape) {
      BoxShape.rectangle => RoundedRectangleBorder(
        borderRadius: effectiveBorderRadius ?? ShapeBorderRadius.none,
      ),
      BoxShape.circle => const CircleBorder(),
    };
    final placeHolder = Builder(
      builder:
      placeholderBuilder ??
              (context) => Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: context.colorScheme.outline.withColorOpacity(.3),
            ),
            child: Icon(Icons.image),
          ),
    );
    Widget child = Visibility(
      visible: imageUrl.isNotEmpty,
      replacement: Container(
        height: height,
        width: width,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        decoration: ShapeDecoration(
          shape: effectiveShapeBorder,
          color: context.colorScheme.surfaceContainer,
        ),
        child: placeHolder,
      ),
      child: ExtendedImage.network(
        imageUrl,
        height: height,
        width: width,
        fit: boxFit,
        shape: effectiveShape,
        borderRadius: effectiveBorderRadius,
        enableLoadState: true,
        handleLoadingProgress: true,
        filterQuality: filterQuality ?? FilterQuality.low,
        loadStateChanged: (state) {
          if (state.extendedImageLoadState == LoadState.loading) {
            return ShimmerSkeleton(radius: ShapeBorderRadius.xSmall,);
          }

          if (state.extendedImageLoadState == LoadState.failed ||
              state.extendedImageLoadState == LoadState.loading) {
            return placeHolder;
          }
          return null;
        },
      ),
    );

    if (onPressed != null || onLongPressed != null) {
      child = GestureDetector(
        onTap: onPressed,
        onLongPress: onLongPressed,
        child: child,
      );
    }

    return Material(
      type: MaterialType.card,
      shape: effectiveShapeBorder,
      child: child,
    );
  }
}

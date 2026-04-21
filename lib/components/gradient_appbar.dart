part of 'components.dart';

class GradientAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String? title;
  final Widget? titleWidget;
  final TextStyle? titleStyle;
  final bool? showBack;
  final VoidCallback? onBackTap;
  final double? titleSpacing;
  final bool? centerTitle;
  final double? height;
  final bool? showDivider;

  const GradientAppBar({
    super.key,
    this.title,
    this.centerTitle,
    this.titleWidget,
    this.showBack,
    this.onBackTap,
    this.titleStyle,
    this.titleSpacing,
    this.height, this.showDivider = false,
  });

  @override
  Widget build(BuildContext context) {
    final showDivider = this.showDivider ?? false;
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false,
      centerTitle: centerTitle ?? true,

      toolbarHeight: height ?? kToolbarHeight,

      titleSpacing: titleSpacing,

      leading: (showBack ?? false || context.navigator.canPop())
          ? Padding(
        padding: const EdgeInsets.only(left: Spacing.small),
        child: Center(
          child: SizedBox(
            height: 36,
            width: 36,
            child: CommonButton.cupertino(
              onTap: onBackTap ?? () => context.navigator.pop(),
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(
                  horizontal: Spacing.medium,
                  vertical: Spacing.small,
                ),
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainer,
                  borderRadius: ShapeBorderRadius.normal,
                  border: Border.all(
                    color: context.colorScheme.outline,
                  ),
                ),
                child: Assets.icons.icArrowBack.svg(),
              ),
            ),
          ),
        ),
      )
          : null,
      bottom:
          showDivider ?
      PreferredSize(preferredSize: preferredSize, child:  Divider()) : null,
      title: titleWidget ??
          Text(
            title!,
            style: titleStyle ?? context.textTheme.bodyLarge!.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w500
            ),
          ),
    );
  }

  @override
  Size get preferredSize {
    return Size.fromHeight(height ?? kToolbarHeight);
  }
}
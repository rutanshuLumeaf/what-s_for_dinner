part of 'components.dart';

class GradientAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final bool? showBack;
  final VoidCallback? onBackTap;

  const GradientAppBar({
    super.key,
    required this.title,
    this.showBack,
    this.onBackTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      centerTitle: true,
      elevation: 0,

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

      title: Text(
        title,
        style: context.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w500,
          color: context.colorScheme.onSurface,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
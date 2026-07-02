part of '../grocery.dart';


class CreateNewGrocery extends StatelessWidget {
  const CreateNewGrocery({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: () {
        context.navigator.pushNamed(SelectDateScreen.routeName);
      },
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
        child: Container(
          height: 120,
          padding: const EdgeInsets.all(Spacing.normal),
          decoration: BoxDecoration(
            borderRadius: ShapeBorderRadius.large,
            color: context.colorScheme.surfaceContainer.withColorOpacity(0.6),
            boxShadow: [
              BoxShadow(
                color: context.colorScheme.shadow.withColorOpacity(0.08),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
            border: Border.all(color: context.colorScheme.surfaceContainer),
          ),
          child: DashedBorderContainer(
            padding: const EdgeInsets.all(Spacing.small),
            dashGap: 4,
            strokeWidth: 2,
            color: context.colorScheme.outline,
            borderRadius: 12,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      _Circle(size: 44, opacity: 0.15),
                      _Circle(size: 36, opacity: 0.25),
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: context.colorScheme.primary,
                        ),
                        alignment: Alignment.center,
                        child: Assets.icons.grocery.icAdd.svg(),
                      ),
                    ],
                  ),
                  Gap(Spacing.xSmall),
                  Text(
                    "Create New Grocery List",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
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
      ),
    );
  }
}

class _Circle extends StatelessWidget {
  final double size;
  final double opacity;

  const _Circle({required this.size, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.colorScheme.primary.withColorOpacity(opacity),
      ),
    );
  }
}

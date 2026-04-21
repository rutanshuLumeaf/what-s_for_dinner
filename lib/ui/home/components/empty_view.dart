part of '../home.dart';

class RecipeEmptyView extends StatelessWidget {
  const RecipeEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Spacing.normal),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Assets.icons.home.icEmptyView.svg(),
          Gap(Spacing.xSmall),
          Text(
            "No meals planned for today",
            textAlign: TextAlign.center,
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          Gap(Spacing.xSmall),
          Text(
            "You haven't planned any meals for today yet. Start planning to stay on track with.",
            textAlign: TextAlign.center,
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w400,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          Gap(Spacing.small),
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: Spacing.small,
              horizontal: Spacing.large,
            ),
            decoration: BoxDecoration(
              color: context.colorScheme.primary,
              borderRadius: ShapeBorderRadius.xLarge,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Assets.icons.dashboard.icAdd.svg(),
                Gap(Spacing.small),
                Text(
                  "Plan today's meal",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.secondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
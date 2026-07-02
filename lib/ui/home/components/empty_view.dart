part of '../home.dart';

class RecipeEmptyView extends StatelessWidget {
  const RecipeEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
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
          "You haven't planned any meals for today yet\nStart planning to stay on track with.",
          textAlign: TextAlign.center,
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w400,
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
        Gap(Spacing.medium),
        SizedBox(
          height: 33,
          child: FilledButton(
            onPressed: () {},
            child: Row(
              spacing: Spacing.xSmall,
              mainAxisSize: MainAxisSize.min,
              children: [
                Assets.icons.dashboard.icAdd.svg(width: 14),
                Text(
                  "Plan today's meal",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
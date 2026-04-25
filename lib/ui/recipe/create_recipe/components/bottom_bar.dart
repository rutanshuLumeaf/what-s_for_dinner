part of '../create_recipe.dart';

class _BottomBar extends StatelessWidget {
  const _BottomBar();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CreateRecipeProvider>();
    return Padding(
      padding:
      EdgeInsets.only(bottom: context.padding.bottom) +
          const EdgeInsets.all(Spacing.normal),
      child: Row(
        children: [
          Expanded(
            child: FilledButton(
              onPressed: () {
                context.navigator.pop();
              },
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
            child: PrimaryButton(
              child: Text(
                "Save",
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () {
                provider.save();
              },
            ),
          ),
        ],
      ),
    );
  }
}
part of '../generate_grocery_list.dart';

class SelectedDatesBottomSheet extends StatelessWidget {
  final List<DateTime> dates;

  static Future<T?> show<T>(
      BuildContext context, {
        required List<DateTime> dates,
      }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) => SelectedDatesBottomSheet(dates: dates),
    );
  }

  const SelectedDatesBottomSheet({super.key, required this.dates});

  @override
  Widget build(BuildContext context) {
    final Map<String, List<DateTime>> grouped = {};

    for (final d in dates) {
      final key = DateFormat('MMMM yyyy').format(d);
      grouped.putIfAbsent(key, () => []).add(d);
    }

    return Container(
      width: context.width,
      height: context.height * 0.7,
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: const BorderRadius.vertical(top: RadiusValues.xLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(Spacing.xSmall),
          Center(
            child: Container(
              width: 60,
              height: 4,
              decoration: BoxDecoration(
                color: context.colorScheme.surfaceContainerLow,
                borderRadius: ShapeBorderRadius.small,
              ),
            ),
          ),
          const Gap(Spacing.medium),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Spacing.normal),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Selected Dates",
                        style: context.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: context.colorScheme.onSurface,
                        ),
                      ),
                      const Gap(Spacing.xSmall),
                      Text(
                        "You have selected the following dates for your meal plans.",
                        style: context.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                CommonButton.cupertino(
                  onTap: () => context.navigator.pop(),
                  child: Container(
                    padding: const EdgeInsets.all(Spacing.small),
                    decoration: BoxDecoration(
                      color: context.colorScheme.secondaryContainer,
                      border: Border.all(
                        color: context.colorScheme.surfaceContainerLow,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Assets.icons.calendar.icClose.svg(),
                  ),
                ),
              ],
            ),
          ),

          const Gap(Spacing.xLarge),

          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                for (final entry in grouped.entries) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Spacing.normal,
                    ),
                    child: Row(
                      children: [
                        Assets.icons.grocery.icCalendar.svg(
                          colorFilter: ColorFilter.mode(
                            context.colorScheme.primary,
                            BlendMode.srcIn,
                          ),
                          height: 26,
                        ),
                        Gap(Spacing.small),
                        Text(
                          entry.key,
                          style: context.textTheme.titleLarge?.copyWith(
                            color: context.colorScheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Gap(Spacing.medium),

                  for (final date in entry.value) ...[
                    const Divider(),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: Spacing.medium,
                        horizontal: Spacing.normal,
                      ),
                      child: Text(
                        '\u2022  ${DateFormat('d MMMM yy').format(date)}',
                        style: context.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                  const Gap(Spacing.xLarge),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
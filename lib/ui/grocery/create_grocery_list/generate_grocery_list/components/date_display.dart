part of '../generate_grocery_list.dart';


class _DateDisplay extends StatelessWidget {
  final bool isCompact;

  const _DateDisplay({this.isCompact = false});

  @override
  Widget build(BuildContext context) {
    final tab = context.select<GenerateGroceryListProvider, DateSelectionTab>(
          (value) => value.selectionTab,
    );
    final isSingleInMulti = context.select<GenerateGroceryListProvider, bool>(
          (value) => value.isMultiSingleSelection,
    );

    return switch (tab) {
      DateSelectionTab.singleDate => _SingleDateRow(isCompact: isCompact),
      DateSelectionTab.dateRange => _RangeDateRow(isCompact: isCompact),
      DateSelectionTab.multipleDates =>
      isSingleInMulti
          ? _SingleDateRow(isCompact: isCompact)
          : _MultiDateRow(isCompact: isCompact),
    };
  }
}

class _SingleDateRow extends StatelessWidget {
  final bool isCompact;

  const _SingleDateRow({this.isCompact = false});

  @override
  Widget build(BuildContext context) {
    final tab = context.select<GenerateGroceryListProvider, DateSelectionTab>(
          (value) => value.selectionTab,
    );
    final label = tab == DateSelectionTab.multipleDates
        ? context.select<GenerateGroceryListProvider, String>(
          (value) => value.multiDatePreviewLabel,
    )
        : context.select<GenerateGroceryListProvider, String>(
          (value) => value.singleDateLabel,
    );

    return Row(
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
          label,
          style:
          (isCompact
              ? context.textTheme.bodyMedium
              : context.textTheme.bodyLarge)
              ?.copyWith(
            color: context.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _RangeDateRow extends StatelessWidget {
  final bool isCompact;

  const _RangeDateRow({this.isCompact = false});

  @override
  Widget build(BuildContext context) {
    final label = context.select<GenerateGroceryListProvider, String>(
          (value) => value.rangeDateLabel,
    );

    return Row(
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
          label,
          style:
          (isCompact
              ? context.textTheme.bodyMedium
              : context.textTheme.bodyLarge)
              ?.copyWith(
            color: context.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _MultiDateRow extends StatelessWidget {
  final bool isCompact;

  const _MultiDateRow({this.isCompact = false});

  @override
  Widget build(BuildContext context) {
    final label = context.select<GenerateGroceryListProvider, String>(
          (value) => value.multiDatePreviewLabel,
    );

    if (label.isEmpty) return const SizedBox.shrink();

    return CommonButton.cupertino(
      onTap: () =>
          context.read<GenerateGroceryListProvider>().openSelectedDatesSheet(),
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
          Expanded(
            child: Text(
              label,
              style:
              (isCompact
                  ? context.textTheme.bodyMedium
                  : context.textTheme.bodyLarge)
                  ?.copyWith(
                color: context.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Gap(Spacing.small),
          Text(
            "See all",
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: context.colorScheme.primary,
          ),
        ],
      ),
    );
  }
}

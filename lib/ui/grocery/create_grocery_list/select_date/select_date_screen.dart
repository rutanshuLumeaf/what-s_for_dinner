part of 'select_date.dart';

class SelectDateScreen extends StatelessWidget {
  static const String routeName = "/select_date_screen";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<SelectDateProvider>(
      create: (context) => SelectDateProvider(context: context),
      child: const SelectDateScreen(),
    );
  }

  const SelectDateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: GradientAppBar(title: "Select Date"),
      body: Padding(
        padding: const EdgeInsets.all(Spacing.normal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Plan Your Groceries",
              style: context.textTheme.headlineSmall?.copyWith(
                color: context.colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
            Gap(Spacing.xSmall),
            Text(
              "Pick one or more dates to prepare your grocery list",
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w400,
              ),
            ),
            Gap(28),
            TabBarWidget<DateSelectionTab>(
              items: DateSelectionTab.values,
              labelBuilder: (context, tab) => tab.label,
              onSelectTab: (tab) =>
                  context.read<SelectDateProvider>().selectTab(tab),
            ),
            Gap(Spacing.normal),
            const _CalendarWidget(),
            Gap(Spacing.normal),
            const _SelectionErrorMessage(),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(Spacing.normal) +
            EdgeInsets.only(bottom: context.padding.bottom),
        child: PrimaryButton(
          onTap: () => context.read<SelectDateProvider>().proceed(),
          child: Text(
            "Proceed",
            style: context.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
              color: context.colorScheme.secondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _SelectionErrorMessage extends StatelessWidget {
  const _SelectionErrorMessage();

  @override
  Widget build(BuildContext context) {
    final showError = context.select<SelectDateProvider, bool>(
          (p) => p.showSelectionError,
    );
    final tab = context.select<SelectDateProvider, DateSelectionTab>(
          (p) => p.currentDateSelectionTab,
    );

    if (!showError) return const SizedBox.shrink();

    final message = switch (tab) {
      DateSelectionTab.singleDate    => "Please select a date to proceed.",
      DateSelectionTab.multipleDates => "Please select at least one date to proceed.",
      DateSelectionTab.dateRange     => "Please select both a start and end date to proceed.",
    };

    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.small),
      child: Text(
        message,
        style: context.textTheme.bodySmall?.copyWith(
          color: context.colorScheme.error,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
part of 'calendar.dart';

class CalendarScreen extends StatelessWidget {
  static const routeName = '/calendar';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CalendarProvider(context: context),
      child: const CalendarScreen(),
    );
  }

  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CalendarProvider>();
    final colors = recipeCategoryColor;

    final focusedDay = context.select<CalendarProvider, DateTime>(
          (value) => value.focusedDay,
    );
    final selectedDay = context.select<CalendarProvider, DateTime>(
          (value) => value.selectedDay,
    );
    final selectedDateLabel = context.select<CalendarProvider, String>(
          (value) => value.selectedDateLabel,
    );
    final recipes = context.select<CalendarProvider, List<Recipe>>(
          (value) => value.recipes,
    );
    final weekDays = context.select<CalendarProvider, List<String>>(
          (value) => value.weekDays,
    );

    return GradientScaffold(
      appBar: GradientAppBar(
        title: "Meal Plan",
        showBack: false,
        showDivider: true,
        titleStyle: context.textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w700,
          color: context.colorScheme.onSurface,
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Spacing.normal),
              child: TableCalendar(
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: focusedDay,
                selectedDayPredicate: (day) => isSameDay(day, selectedDay),

                startingDayOfWeek: StartingDayOfWeek.sunday,

                calendarFormat: CalendarFormat.month,
                availableCalendarFormats: const {CalendarFormat.month: ''},

                onDaySelected: (selected, focused) =>
                    provider.onDaySelected(selected, focused),
                onPageChanged: (focused) =>
                    provider.onPageChanged(focused),

                eventLoader: (day) =>
                    provider.getMealsForDate(day),

                headerVisible: true,
                headerStyle: HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                  leftChevronVisible: true,
                  rightChevronVisible: true,
                  headerPadding: const EdgeInsets.symmetric(
                    vertical: Spacing.medium,
                  ),
                  titleTextStyle: context.textTheme.bodyLarge!.copyWith(
                    fontWeight: FontWeight.w500,
                    color: context.colorScheme.onSurface,
                  ),
                  leftChevronIcon: StyledChevron(icon: Assets.icons.calendar.icArrowLeft.svg()),
                  rightChevronIcon: StyledChevron(icon: Assets.icons.calendar.icArrowRight.svg()),
                  leftChevronMargin: EdgeInsets.zero,
                  rightChevronMargin: EdgeInsets.zero,
                  leftChevronPadding: EdgeInsets.symmetric(
                      horizontal: Spacing.medium),
                  rightChevronPadding: EdgeInsets.symmetric(
                      horizontal: Spacing.medium),
                ),

                daysOfWeekVisible: true,
                daysOfWeekHeight: 40,
                daysOfWeekStyle: DaysOfWeekStyle(
                  dowTextFormatter: (date, locale) =>
                  weekDays[date.weekday % 7],
                  weekdayStyle: context.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w500,
                    color: context.colorScheme.onSurface,
                  ),
                  weekendStyle: context.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w500,
                    color: context.colorScheme.onSurface,
                  ),
                ),


                calendarBuilders: CalendarBuilders(
                  defaultBuilder: (context, day, focusedDay) =>
                      _DayCell(
                        day: day,
                        focusedDay: focusedDay,
                        selectedDay: selectedDay,
                        colors: colors,
                        meals: provider.getMealsForDate(day),
                        onTap: () =>
                            provider
                                .onDaySelected(day, focusedDay),
                      ),
                  selectedBuilder: (context, day, focusedDay) =>
                      _DayCell(
                        day: day,
                        focusedDay: focusedDay,
                        selectedDay: selectedDay,
                        colors: colors,
                        meals: provider.getMealsForDate(day),
                        onTap: () =>
                            provider
                                .onDaySelected(day, focusedDay),
                      ),
                  todayBuilder: (context, day, focusedDay) =>
                      _DayCell(
                        day: day,
                        focusedDay: focusedDay,
                        selectedDay: selectedDay,
                        colors: colors,
                        meals: provider.getMealsForDate(day),
                        onTap: () =>
                            provider
                                .onDaySelected(day, focusedDay),
                      ),
                  outsideBuilder: (context, day, focusedDay) =>
                      _DayCell(
                        day: day,
                        focusedDay: focusedDay,
                        selectedDay: selectedDay,
                        colors: colors,
                        meals: provider.getMealsForDate(day),
                        onTap: () =>
                            provider
                                .onDaySelected(day, focusedDay),
                      ),
                  markerBuilder: (context, day, events) =>
                  const SizedBox.shrink(),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Spacing.normal,
                vertical: Spacing.small,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    selectedDateLabel,
                    style: context.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: context.colorScheme.onSurface,
                    ),
                  ),
                  if(recipes.isNotEmpty)
                    ...[
                  CommonButton.cupertino(
                    onTap: () {
                      provider. showAddMealBottomSheet();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Spacing.small,
                        vertical: Spacing.small,
                      ),
                      decoration: BoxDecoration(
                        color: context.colorScheme.primary,
                        borderRadius: ShapeBorderRadius.xLarge,
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.add, color: Colors.white, size: 18),
                          const Gap(Spacing.xSmall),
                          Text(
                            "Add Meal Plan",
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.onPrimary,
                              fontWeight: FontWeight.w500
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),]
                ],
              ),
            ),

            const Gap(Spacing.large),
            if (recipes.isEmpty) ...[
              SizedBox(
                height: context.height * 0.35,
                child: const Center(
                  child: _EmptyView(),
                ),
              ),
            ]
            else
              ...[
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                      horizontal: Spacing.normal),
                  itemCount: recipes.length,
                  separatorBuilder: (context, index) =>
                  const Gap(Spacing.medium),
                  itemBuilder: (context, index) =>
                      RecipeCell(recipe: recipes[index]),
                )
              ],

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }


}



class StyledChevron extends StatelessWidget {
  const StyledChevron({super.key,
    required this.icon,
  });

  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34,
      width: 34,
      padding: EdgeInsets.all(Spacing.medium),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.onSurface.withColorOpacity(0.08),
            offset: const Offset(0, 2),
            blurRadius: 4,
          ),
        ],
        color: context.colorScheme.surfaceContainer,
        borderRadius: ShapeBorderRadius.medium,
      ),
      child: icon,
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.focusedDay,
    required this.selectedDay,
    required this.colors,
    required this.meals,
    required this.onTap,
  });

  final DateTime day;
  final DateTime focusedDay;
  final DateTime selectedDay;
  final dynamic colors;
  final List<RecipeCategory> meals;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isSelected = isSameDay(day, selectedDay);
    final isToday = isSameDay(day, DateTime.now());
    final isCurrentMonth = day.month == focusedDay.month;

    return CommonButton.cupertino(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected
                  ? context.colorScheme.primary
                  : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Text(
              "${day.day}",
              style: context.textTheme.bodyMedium?.copyWith(
                color: isSelected
                    ? Colors.white
                    : isToday
                    ? context.colorScheme.primary
                    : isCurrentMonth
                    ? context.colorScheme.onSurface
                    : context.colorScheme.surfaceContainerHigh,
                fontWeight: isSelected || isToday
                    ? FontWeight.w700
                    : FontWeight.w500,
              ),
            ),
          ),
          const Gap(2),
          SizedBox(
            height: 4,
            child: meals.isNotEmpty
                ? Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: meals.map((meal) {
                Color dotColor;
                switch (meal) {
                  case RecipeCategory.breakfast:
                    dotColor = colors.breakfast;
                    break;
                  case RecipeCategory.lunch:
                    dotColor = colors.lunch;
                    break;
                  case RecipeCategory.dinner:
                    dotColor = colors.dinner;
                    break;
                }
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                );
              }).toList(),
            )
                : null,
          ),
        ],
      ),
    );
  }
}





class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    final selectedDateLabel = context.select<CalendarProvider, String>(
          (value) => value.selectedDateLabel,
    );
    final provider = context.read<CalendarProvider>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Spacing.xxxLarge),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "No meal plan $selectedDateLabel",
            textAlign: TextAlign.center,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: context.colorScheme.onSurface,
            ),
          ),
          const Gap(Spacing.xSmall),
          Text(
            textAlign: TextAlign.center,
            "You haven't added any meals for this date Choose a recipe or create a new one.",
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w400,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const Gap(Spacing.small),
          CommonButton.cupertino(
            onTap: () => provider.showAddMealBottomSheet(),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: Spacing.large,
                vertical: Spacing.small,
              ),
              decoration: BoxDecoration(
                color: context.colorScheme.primary,
                borderRadius: ShapeBorderRadius.xLarge,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                   Icon(Icons.add, color: context.colorScheme.onPrimary, size: 18),
                  const Gap(Spacing.xSmall),
                  Text(
                    "Add meal for this date",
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
      ),
    );
  }
}


part of '../calendar.dart';

class _CalendarWidget extends StatelessWidget {
  const _CalendarWidget();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CalendarProvider>();

    final focusedDay = context.select<CalendarProvider, DateTime>(
          (value) => value.focusedDay,
    );
    final selectedDay = context.select<CalendarProvider, DateTime>(
          (value) => value.selectedDay,
    );

    final weekDays = context.select<CalendarProvider, List<String>>(
          (value) => value.weekDays,
    );

    return Padding(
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
            leftChevronIcon: StyledChevron(icon: Assets.icons.calendar.icArrowLeft.path),
            rightChevronIcon: StyledChevron(icon: Assets.icons.calendar.icArrowRight.path),
            leftChevronMargin: EdgeInsets.zero,
            rightChevronMargin: EdgeInsets.zero,

            leftChevronPadding: EdgeInsets.zero,
            rightChevronPadding: EdgeInsets.zero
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
                colors: context.recipeCategoryColor,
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
                colors: context.recipeCategoryColor,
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
                colors: context.recipeCategoryColor,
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
                colors: context.recipeCategoryColor,
                meals: provider.getMealsForDate(day),
                onTap: () =>
                    provider
                        .onDaySelected(day, focusedDay),
              ),
          markerBuilder: (context, day, events) =>
          const SizedBox.shrink(),
        ),
      ),
    );
  }
}



class StyledChevron extends StatelessWidget {
  const StyledChevron({super.key,
    required this.icon,
  });

  final String icon;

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
      child: SvgPicture.asset(icon),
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


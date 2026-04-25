part of '../select_date.dart';

class _CalendarWidget extends StatelessWidget {
  const _CalendarWidget();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<SelectDateProvider>();
    final currentMonth = context.select<SelectDateProvider, DateTime>(
      (value) => value.activeMonth,
    );
    final startDate = context.select<SelectDateProvider, DateTime?>(
      (value) => value.periodStart,
    );
    final endDate = context.select<SelectDateProvider, DateTime?>(
      (value) => value.periodEnd,
    );
    final markedDays = context.select<SelectDateProvider, List<DateTime>>(
      (value) => value.markedDays,
    );
    final activeMode = context.select<SelectDateProvider, DateSelectionTab>(
      (value) => value.currentDateSelectionTab,
    );

    final boundaryStart = DateTime.now();
    final boundaryEnd = DateTime.now().add(const Duration(days: 365));
    final atFirstMonth =
        currentMonth.year == boundaryStart.year &&
        currentMonth.month == boundaryStart.month;
    final atLastMonth =
        currentMonth.year == boundaryEnd.year &&
        currentMonth.month == boundaryEnd.month;

    return TableCalendar(
      availableGestures: AvailableGestures.horizontalSwipe,
      rangeStartDay: activeMode == DateSelectionTab.dateRange
          ? startDate
          : null,
      rangeEndDay: activeMode == DateSelectionTab.dateRange ? endDate : null,
      rangeSelectionMode: activeMode == DateSelectionTab.dateRange
          ? RangeSelectionMode.toggledOn
          : RangeSelectionMode.toggledOff,
      daysOfWeekStyle: DaysOfWeekStyle(
        dowTextFormatter: (date, locale) =>
            DateFormat.E(locale).format(date)[0],
        weekendStyle: context.textTheme.bodyMedium!.copyWith(
          color: context.colorScheme.onSurface,
        ),
        weekdayStyle: context.textTheme.bodyMedium!.copyWith(
          color: context.colorScheme.onSurface,
        ),
      ),

      focusedDay: currentMonth,
      firstDay: boundaryStart,
      lastDay: boundaryEnd,
      calendarFormat: CalendarFormat.month,
      rowHeight: 50,
      daysOfWeekHeight: 45,
        headerStyle: HeaderStyle(
          titleCentered: true,
          formatButtonVisible: false,
          leftChevronPadding: EdgeInsets.zero,
          rightChevronPadding: EdgeInsets.zero,
          leftChevronMargin: EdgeInsets.zero,
          rightChevronMargin: EdgeInsets.zero,
          leftChevronIcon: _NavArrowButton(
            iconData: Icons.arrow_back_ios_new_rounded,
            isDisabled: atFirstMonth,
          ),
          rightChevronIcon: _NavArrowButton(
            iconData: Icons.arrow_forward_ios_rounded,
            isDisabled: atLastMonth,
          ),
        ),

      onDaySelected: (tappedDay, focusedDay) {
        provider.handleDayTap(tappedDay);
      },
      onPageChanged: (newMonth) {
        provider.shiftFocusedMonth(newMonth);
      },
      calendarBuilders: CalendarBuilders(
        rangeStartBuilder: (context, day, focusedDay) {
          return _DayTile(day: day, isHighlighted: true);
        },
        rangeEndBuilder: (context, day, focusedDay) {
          return _DayTile(day: day, isHighlighted: true);
        },
        defaultBuilder: (context, day, focusedDay) {
          bool isHighlighted = false;
          if (activeMode == DateSelectionTab.singleDate ||
              activeMode == DateSelectionTab.multipleDates) {
            isHighlighted = markedDays.any((d) => DateUtils.isSameDay(d, day));
          }
          if (activeMode == DateSelectionTab.dateRange) {
            isHighlighted = markedDays.any((d) => DateUtils.isSameDay(d, day));
          }
          return _DayTile(day: day, isHighlighted: isHighlighted);
        },
        rangeHighlightBuilder: (context, day, isWithinRange) {
          if (!isWithinRange) return null;

          final isSpanStart = DateUtils.isSameDay(day, startDate);
          final isSpanEnd = DateUtils.isSameDay(day, endDate);
          final isSunday = day.weekday == DateTime.sunday;
          final isSaturday = day.weekday == DateTime.saturday;

          final isRowStart = isSpanStart || isSunday;
          final isRowEnd = isSpanEnd || isSaturday;

          return LayoutBuilder(
            builder: (context, constraints) {
              final cellHeight = constraints.maxHeight;
              final cellWidth = constraints.maxWidth;
              const bandHeight = 37.0;
              final topOffset = (cellHeight - bandHeight) / 2;

              return Stack(
                children: [
                  Positioned(
                    top: topOffset,
                    left: isRowStart ? cellWidth * 0.11 : 0,
                    right: isRowEnd ? cellWidth * 0.11 : 0,
                    height: bandHeight,
                    child: Container(
                      decoration: BoxDecoration(
                        color: context.colorScheme.outlineVariant,
                        borderRadius: BorderRadius.horizontal(
                          left: isRowStart ? RadiusValues.xLarge : Radius.zero,
                          right: isRowEnd ? RadiusValues.xLarge : Radius.zero,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
        todayBuilder: (context, day, focusedDay) {
          bool isHighlighted = false;
          if (activeMode == DateSelectionTab.singleDate) {
            isHighlighted = markedDays.any((d) => DateUtils.isSameDay(d, day));
          }
          if (activeMode == DateSelectionTab.multipleDates) {
            isHighlighted = markedDays.any((d) => DateUtils.isSameDay(d, day));
          }
          if (activeMode == DateSelectionTab.dateRange) {
            if (startDate != null && endDate != null) {
              final withinSpan =
                  !day.isBefore(startDate) && !day.isAfter(endDate);
              if (!withinSpan) isHighlighted = false;
            }
          }
          return _DayTile(
            day: day,
            isCurrentDay: true,
            isHighlighted: isHighlighted,
          );
        },
        disabledBuilder: (context, day, focusedDay) =>
            _DayTile(day: day, isDimmed: true),
      ),
    );
  }
}

class _DayTile extends StatelessWidget {
  final DateTime day;
  final bool isCurrentDay;
  final bool isHighlighted;
  final bool isDimmed;

  const _DayTile({
    required this.day,
    this.isCurrentDay = false,
    this.isHighlighted = false,
    this.isDimmed = false,
  });

  @override
  Widget build(BuildContext context) {
    final accent = context.colorScheme.primary;
    return SizedBox.expand(
      child: Center(
        child: Container(
          height: 24,
          width: 24,
          decoration: BoxDecoration(
            color: isHighlighted ? accent : null,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            day.day.toString(),
            style: context.textTheme.bodyMedium?.copyWith(
              color: isDimmed
                  ? context.colorScheme.onSurfaceVariant.withColorOpacity(.5)
                  : isHighlighted
                  ? context.colorScheme.onPrimary
                  : context.colorScheme.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _NavArrowButton extends StatelessWidget {
  final IconData iconData;
  final bool isDisabled;

  const _NavArrowButton({required this.iconData, required this.isDisabled});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      width: 36,
      decoration: ShapeDecoration(
        color: context.colorScheme.onPrimary,
        shape: RoundedSuperellipseBorder(
          borderRadius: ShapeBorderRadius.medium,
        ),
        shadows: isDisabled
            ? []
            : [
                BoxShadow(
                  color: context.colorScheme.surfaceBright.withValues(
                    alpha: 0.08,
                  ),
                  offset: const Offset(0, 2),
                  blurRadius: 4,
                ),
              ],
      ),
      child: Icon(
        iconData,
        size: 18,
        color: isDisabled ? Colors.grey : context.colorScheme.onSurface,
      ),
    );
  }
}
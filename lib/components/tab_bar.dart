part of 'components.dart';

class TabBarWidget<T> extends StatelessWidget {
  final List<T> items;
  final String Function(BuildContext context, T item) labelBuilder;
  final void Function(T item) onSelectTab;

  const TabBarWidget({
    super.key,
    required this.items,
    required this.labelBuilder,
    required this.onSelectTab,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: ShapeBorderRadius.normal,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
        child: Container(
          height: 44,
          decoration: BoxDecoration(
            borderRadius: ShapeBorderRadius.normal,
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
          child: DefaultTabController(
            length: items.length,
            child: TabBar(
              onTap: (index) => onSelectTab(items[index]),
              tabs: items.map((item) {
                return Tab(text: labelBuilder(context, item));
              }).toList(),
              padding: const EdgeInsets.all( Spacing.xSmall),
              indicator: BoxDecoration(
                borderRadius: ShapeBorderRadius.medium,
                color: context.colorScheme.primary,
                boxShadow: [
                  BoxShadow(
                    color: context.colorScheme.shadow.withColorOpacity(0.08),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  )
                ]
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              splashFactory: NoSplash.splashFactory,
              overlayColor: WidgetStateProperty.all(Colors.transparent),
              labelColor: context.colorScheme.onPrimary,
              unselectedLabelColor: context.colorScheme.surfaceTint,
              labelStyle: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
              unselectedLabelStyle: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
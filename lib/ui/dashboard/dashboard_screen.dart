part of 'dashboard.dart';

class DashboardScreen extends StatelessWidget {
  static const String routeName = '/dashboard';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<DashboardProvider>(
      create: (context) => DashboardProvider(context: context),
      child: const DashboardScreen(),
    );
  }

  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedTab = context.select<DashboardProvider, DashboardTab>(
          (value) => value.selectedTab,
    );

    return Scaffold(
      extendBody: true,
      bottomNavigationBar: _BottomBar(),
      body: switch (selectedTab) {
        DashboardTab.home => HomeScreen.builder(context),
        DashboardTab.calendar => CalendarScreen.builder(context),
        DashboardTab.profile => ProfileScreen.builder(context),
        DashboardTab.grocery => GroceryListScreen.builder(context),
        _ => const SizedBox(),
      },
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.normal,
        vertical: Spacing.medium
      )+EdgeInsets.only(bottom: context.padding.bottom),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _BottomBarItem(
            icon: Assets.icons.dashboard.icHome.path,
            selectedIcon: Assets.icons.dashboard.icHomeSelected.path,
            label: "Home",
            tab: DashboardTab.home,
          ),
          _BottomBarItem(
            icon: Assets.icons.dashboard.icCalendar.path,
            selectedIcon: Assets.icons.dashboard.icCalendarSelected.path,
            label: "Calendar",
            tab: DashboardTab.calendar,
          ),

          _CenterAddButton(),

          _BottomBarItem(
            icon: Assets.icons.dashboard.icGrocery.path,
            selectedIcon: Assets.icons.dashboard.icGrocerySelected.path,
            label: "Grocery",
            tab: DashboardTab.grocery,
          ),
          _BottomBarItem(
            icon: Assets.icons.dashboard.icProfile.path,
            selectedIcon: Assets.icons.dashboard.icProfileSelected.path,
            label: "Profile",
            tab: DashboardTab.profile,
          ),
        ],
      ),
    );
  }
}

class _CenterAddButton extends StatelessWidget {
  const _CenterAddButton();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<DashboardProvider>();
    return CommonButton.cupertino(
      onTap: () {
        provider.onClickAddRecipe();
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: Spacing.normal),
        padding: EdgeInsets.all(Spacing.medium),
        decoration: BoxDecoration(
          gradient: AppGradients.bottomBarGradient,
          borderRadius: ShapeBorderRadius.medium,
          boxShadow: [
            BoxShadow(
              color: context.colorScheme.primary.withValues(alpha: 0.40),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Assets.icons.dashboard.icAdd.svg(
        ),
      ),
    );
  }
}

class _BottomBarItem extends StatelessWidget {
  final String icon;
  final String selectedIcon;
  final String? label;
  final DashboardTab tab;

  const _BottomBarItem({
    required this.icon,
    required this.selectedIcon,
    this.label,
    required this.tab,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = context.select<DashboardProvider, bool>(
          (value) => value.selectedTab == tab,
    );

    return Expanded(
      child: CommonButton.cupertino(
        onTap: () {
          context.read<DashboardProvider>().selectTab(tab);
        },
        radius: Spacing.small,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(isSelected ? selectedIcon : icon),
            const Gap(Spacing.xSmall),
            Text(
              label ?? '',
              style: context.textTheme.bodySmall?.copyWith(
                color: isSelected
                    ? context.colorScheme.primary
                    : context.colorScheme.surfaceContainerHigh,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
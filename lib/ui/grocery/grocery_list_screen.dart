part of 'grocery.dart';

class GroceryListScreen extends StatelessWidget {
  static const String routeName = '/grocery_list';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<GroceryListProvider>(
      create: (context) => GroceryListProvider(context: context),
      child: const GroceryListScreen(),
    );
  }

  const GroceryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: GradientAppBar(
        title: "Grocery Lists",
        titleStyle: context.textTheme.headlineSmall?.copyWith(
          color: context.colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
        showDivider: true,
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(Spacing.normal),
        child: Column(
          children: [
            const _CreateNewGrocery(),
            Gap(Spacing.xLarge),
            const _GroceryList(),
          ],
        ),
      ),
    );
  }
}

class _GroceryList extends StatelessWidget {
  const _GroceryList();

  @override
  Widget build(BuildContext context) {
    final groceries = context.select<GroceryListProvider, List<GroceryModel>>(
          (provider) => provider.groceries,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "My Grocery List",
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),

        ListView.separated(
          itemCount: groceries.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(vertical: Spacing.medium)+EdgeInsets.only(bottom: context.padding.bottom),
          separatorBuilder: (context, index) => Gap(Spacing.small),
          itemBuilder: (context, index) {
            final grocery = groceries[index];
            return GroceryCell(grocery: grocery);
          },
        ),
      ],
    );
  }
}


class _GroceryOptionsMenu extends StatelessWidget {
  const _GroceryOptionsMenu();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PopUpMenuItem(
          title: "Mark All as Complete",
          icon: Assets.icons.grocery.icCheck.svg(),
          onTap: () {
            context.navigator.pop();
          },
        ),

        PopUpMenuItem(
          title: "Delete Recipe",
          icon: Assets.icons.home.icDelete.svg(),
          isDelete: true,
          onTap: () {
            context.navigator.pop();
          },
        ),
      ],
    );
  }
}

class _CreateNewGrocery extends StatelessWidget {
  const _CreateNewGrocery();

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: () {
        context.navigator.pushNamed(SelectDateScreen.routeName);
      },
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
        child: Container(
          height: 120,
          padding: const EdgeInsets.all(Spacing.normal),
          decoration: BoxDecoration(
            borderRadius: ShapeBorderRadius.large,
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
          child: DashedBorderContainer(
            padding: const EdgeInsets.all(Spacing.small),
            dashGap: 4,
            strokeWidth: 2,
            color: context.colorScheme.outline,
            borderRadius: 12,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      _Circle(size: 44, opacity: 0.15),
                      _Circle(size: 36, opacity: 0.25),
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: context.colorScheme.primary,
                        ),
                        alignment: Alignment.center,
                        child: Assets.icons.grocery.icAdd.svg(),
                      ),
                    ],
                  ),
                  Gap(Spacing.xSmall),
                  Text(
                    "Create New Grocery List",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.surfaceTint,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Circle extends StatelessWidget {
  final double size;
  final double opacity;

  const _Circle({required this.size, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.colorScheme.primary.withColorOpacity(opacity),
      ),
    );
  }
}

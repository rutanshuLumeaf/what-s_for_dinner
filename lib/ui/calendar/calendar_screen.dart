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

    final recipes = context.select<CalendarProvider, List<RecipeModel>>(
          (value) => value.recipes,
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
        padding: EdgeInsets.only(bottom: context.padding.bottom+Spacing.normal),
        child: Column(
          children: [

            _CalendarWidget(),
            _SelectedDateAndAddPlan(),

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
                      RecipeCell(recipeModel: recipes[index]),
                )
              ],

          ],
        ),
      ),
    );
  }


}





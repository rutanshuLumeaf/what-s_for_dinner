part of 'home.dart';


class HomeScreen extends StatelessWidget {
  static const String routeName = "/home";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<HomeProvider>(
      create: (context) => HomeProvider(context: context),
      child: HomeScreen(),
    );
  }

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: GradientAppBar(
        showBack: false,
        titleSpacing: 0,
        showDivider: true,
        height: 65,
        titleWidget: _HomeAppBar(),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: Spacing.normal,
                left: Spacing.normal,
                bottom: Spacing.medium,
              ),
              child: Text(
                "Popular This Week",
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            CarouselSlider.builder(
              itemCount: 3,
              itemBuilder: (context, index, realIndex) {
                return CarouselImage();
              },
              options: CarouselOptions(
                enlargeCenterPage: true,
                autoPlay: true,
                autoPlayInterval: 3.seconds,
                enableInfiniteScroll: true,
              ),
            ),
            Gap(Spacing.xLarge),
            _TodayRecipe(),
          ],
        ),
      ),
    );
  }
}


class _TodayRecipe extends StatelessWidget {
  const _TodayRecipe();

  @override
  Widget build(BuildContext context) {
    final recipes = context.select<HomeProvider, List<Recipe>>(
          (provider) => provider.recipes,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Spacing.normal),
          child: Text(
            "Today Recipe",
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Gap(Spacing.medium),
        recipes.isEmpty
            ? SizedBox(
    height: context.height * 0.35,
    child: const Center(
    child: RecipeEmptyView(),
    ),
    )
            : ListView.separated(
          shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: Spacing.normal,
              ),
              itemCount: recipes.length,
              separatorBuilder: (context, index) => Gap(Spacing.medium),
              itemBuilder: (context, index) {
                return RecipeCell(recipe: recipes[index]);
              },
            ),
        SizedBox(height: 100),
      ],
    );
  }
}


class CarouselImage extends StatelessWidget {
  const CarouselImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        height: 184,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: context.colorScheme.shadow.withOpacity(0.12),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
          borderRadius: ShapeBorderRadius.xLarge,
        ),
        child: ClipRRect(

          borderRadius: ShapeBorderRadius.xLarge,
          child: Stack(
            children: [
              NetworkImageBuilder(
                imageUrl:
                    "https://res.cloudinary.com/dzz94crx8/image/upload/v1776417162/What%27s%20for%20dinner/pizza.jpg",
                width: context.width,
                boxFit: BoxFit.cover,
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        context.colorScheme.onSurface.withOpacity(0.75),
                        context.colorScheme.onSurface.withOpacity(0.0),
                      ],
                    ),
                  ),
                ),
              ),

              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Spacing.small,
                    vertical: Spacing.xSmall,
                  ),
                  decoration: BoxDecoration(
                    color: context.colorScheme.secondary,
                    borderRadius: ShapeBorderRadius.xLarge,
                  ),
                  child: Text(
                    "\u2022 Breakfast",
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              Positioned(
                bottom: 12,
                left: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.all(Spacing.medium),
                  decoration: BoxDecoration(
                    borderRadius: ShapeBorderRadius.medium,
                    color: context.colorScheme.onSurface.withColorOpacity(0.8),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,

                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "BBQ Chicken Pizza",
                              style: context.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: context.colorScheme.onPrimary,
                              ),
                            ),

                            const Gap(Spacing.small),

                            _ItemDetails(
                              icon: Assets.icons.home.icKcal.svg(),
                              details: "320 kcal",
                            ),
                            Gap(Spacing.xSmall),

                            _ItemDetails(
                              icon: Assets.icons.home.icItems.svg(),
                              details: "5 Items",
                            ),
                            Gap(Spacing.xSmall),

                            _ItemDetails(
                              icon: Assets.icons.home.icPeople.svg(),
                              details: "4 People",
                            ),
                          ],
                        ),
                      ),

                      const Gap(Spacing.small),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Spacing.medium,
                          vertical: Spacing.small,
                        ),
                        decoration: BoxDecoration(
                          color: context.colorScheme.secondary,
                          borderRadius: ShapeBorderRadius.xLarge,
                        ),
                        child: Row(
                          children: [
                            Assets.icons.home.icClock.svg(),
                            const Gap(Spacing.xSmall),
                            Text(
                              "35 mins",
                              style: context.textTheme.bodySmall?.copyWith(
                                color: context.colorScheme.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ItemDetails extends StatelessWidget {
  final Widget icon;
  final String details;

  const _ItemDetails({required this.icon, required this.details});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(width: 20, height: 20, child: Center(child: icon)),

        const Gap(Spacing.xSmall),

        Expanded(
          child: Text(
            details,
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colorScheme.onPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _HomeAppBar extends StatelessWidget {
  const _HomeAppBar();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: Spacing.normal),
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: context.colorScheme.primary),
                ),
                child: NetworkImageBuilder.circle(
                  imageUrl:
                      "https://res.cloudinary.com/dzz94crx8/image/upload/v1776415623/What%27s%20for%20dinner/person.jpg",
                  boxFit: BoxFit.cover,
                  size: 40,
                ),
              ),
              Gap(Spacing.small),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Good Morning,",
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Gap(Spacing.xSmall),
                  Text(
                    "Christopher Johnson",
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

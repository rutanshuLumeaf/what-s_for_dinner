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
                return _CarouselImage();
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



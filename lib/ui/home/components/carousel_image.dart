part of '../home.dart';



class _CarouselImage extends StatelessWidget {
  const _CarouselImage();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Spacing.small),
      child: Container(
        height: 184,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: context.colorScheme.shadow.withColorOpacity(0.12),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
          borderRadius: ShapeBorderRadius.large,
        ),
        child: ClipRRect(

          borderRadius: ShapeBorderRadius.large,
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
                    gradient: AppGradients.carouselImageGradient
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
                  child: Row(
                    spacing: Spacing.xSmall,
                    children: [
                      CircleAvatar(
                        radius: 3,
                        backgroundColor: context.colorScheme.primary,
                      ),
                      Text(
                        "Breakfast",
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colorScheme.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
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
                              icon: Assets.icons.home.icKcal.path,
                              details: "320 kcal",
                            ),
                            Gap(Spacing.xSmall),

                            _ItemDetails(
                              icon: Assets.icons.home.icItems.path,
                              details: "5 Items",
                            ),
                            Gap(Spacing.xSmall),

                            _ItemDetails(
                              icon: Assets.icons.home.icPeople.path,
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
                          spacing: Spacing.xSmall,
                          children: [
                            Assets.icons.home.icClock.svg(),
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
  final String icon;
  final String details;

  const _ItemDetails({required this.icon, required this.details});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: Spacing.xSmall,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(icon,height: 14),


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

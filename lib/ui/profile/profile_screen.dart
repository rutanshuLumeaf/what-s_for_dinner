part of 'profile.dart';

class ProfileScreen extends StatelessWidget {
  static const routeName = '/profile';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<ProfileProvider>(
      create: (context) => ProfileProvider(context: context),
      child: ProfileScreen(),
    );
  }

  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
        appBar: GradientAppBar(
          actions: [
            _SettingsButton(),
          ],
          centerTitle: false,
          titleStyle: context.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: context.colorScheme.onSurface,
          ),
          showDivider: true,
          showBack: false,

          title: "Profile & Settings",
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(Spacing.normal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _UserInfo(),
              Gap(Spacing.xLarge),
              // _MyRecipeSection()
              _EmptyView()
            ],
          ),
        )
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}


class _MyRecipeSection extends StatelessWidget {
  const _MyRecipeSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              "My Recipes Section",
              style: context.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: context.colorScheme.onSurface,
              ),
            ),
            Spacer(),
            Assets.icons.profile.icGrocery.svg(),
            Gap(Spacing.xSmall),
            Text("(20)",
              style: context.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: context.colorScheme.primary,
              ),
            )
          ],
        )
      ],
    );
  }
}



class _UserInfo extends StatelessWidget {
  const _UserInfo();

  @override
  Widget build(BuildContext context) {
    return               Stack(
      children: [
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: context.colorScheme.primary,
                      width: 1.2
                  )
              ),
              child: Container(
                  margin: EdgeInsets.all(Spacing.xSmall),
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: context.colorScheme.outlineVariant)
                  ),
                  child: NetworkImageBuilder.circle(
                    imageUrl: "https://res.cloudinary.com/dzz94crx8/image/upload/v1777097682/What%27s%20for%20dinner/person.png",
                    size: 72,
                    boxFit: BoxFit.cover,)),
            ),
            Gap(Spacing.medium),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Christopher Johnson",
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: context.colorScheme.onSurface,
                  ),
                ),
                Gap(Spacing.xSmall),
                Text(
                  'christopherjohnson@gamil.com',
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                )
              ],
            ),
          ],
        ),
        Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding:EdgeInsets.symmetric(horizontal: Spacing.small,vertical: Spacing.xSmall),
              decoration: BoxDecoration(
                  color: context.colorScheme.secondary,
                  borderRadius: ShapeBorderRadius.xLarge,
                  border: Border.all(color: context.colorScheme.primary)
              ),
              child: Row(
                children: [
                  Assets.icons.grocery.icEdit.svg(),
                  Gap(Spacing.xSmall),
                  Text(
                    "Edit",
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                      color: context.colorScheme.primary,
                    ),
                  )
                ],
              ),
            )
        )
      ],
    );
  }
}


class _SettingsButton extends StatelessWidget {
  const _SettingsButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: Spacing.normal),
      padding: EdgeInsets.all(Spacing.small),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: ShapeBorderRadius.normal,
        border: Border.all(
          color: context.colorScheme.outline,
        ),
      ),
      child: Assets.icons.profile.icSettings.svg(),
    );
  }
}

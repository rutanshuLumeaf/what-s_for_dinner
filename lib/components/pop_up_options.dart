part of 'components.dart';

class PopUpOptionsMenu extends StatelessWidget {
  final Widget options;
  const PopUpOptionsMenu({super.key, required this.options});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: ShapeBorderRadius.medium,
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.shadow.withColorOpacity(0.12),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: IntrinsicWidth(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            options
          ],
        ),
      ),
    );
  }
}


class PopUpMenuItem extends StatelessWidget {
  final String icon;
  final String title;
  final bool isDelete;
  final VoidCallback onTap;

  const PopUpMenuItem({
    super.key,
    required this.title,
    required this.icon,
    this.isDelete = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CommonButton.material(
      onTap:() {
        context.navigator.pop();
        onTap.call();
      },
      child: Padding(
        padding:
        const EdgeInsets.symmetric(vertical: Spacing.small) +
            const EdgeInsets.only(left: Spacing.medium, right: Spacing.normal),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(icon),
              const Gap(Spacing.xSmall),
              Text(
                title,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: isDelete
                      ? context.colorScheme.onErrorContainer
                      : context.colorScheme.onSurface,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

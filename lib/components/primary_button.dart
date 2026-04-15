part of 'components.dart';

class PrimaryButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;
  final double? height;
  final double? width;
  const PrimaryButton({super.key, required this.child, required this.onTap, this.height, this.width});

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        height: height,
        width: width,
        padding: EdgeInsets.symmetric(vertical: Spacing.medium,horizontal: Spacing.large),
        decoration: BoxDecoration(
          gradient: AppGradients.filledButtonGradient,
          borderRadius: ShapeBorderRadius.xLarge,
        ),
        child: child,
      ),
    );
  }
}

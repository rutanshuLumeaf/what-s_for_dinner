part of 'components.dart';

class PrimaryButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;
  final double? height;
  final double? width;
  final EdgeInsetsGeometry? margin;
  
  const PrimaryButton({super.key, required this.child, required this.onTap, this.height, this.width, this.margin});

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: onTap,
      child: Container(
        margin: margin,
        alignment: Alignment.center,
        height: height ?? 44,
        width: width,
        padding: EdgeInsets.symmetric(horizontal: Spacing.large),
        decoration: BoxDecoration(
          gradient: AppGradients.filledButtonGradient,
          borderRadius: ShapeBorderRadius.xLarge,
        ),
        child: child,
      ),
    );
  }
}
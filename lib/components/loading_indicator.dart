part of 'components.dart';

class LoadingIndicator extends StatefulWidget {
  const LoadingIndicator({super.key, this.size = 56});

  final double size;

  @override
  State<LoadingIndicator> createState() => _LoadingIndicatorState();
}

class _LoadingIndicatorState extends State<LoadingIndicator> {
  @override
  Widget build(BuildContext context) {
    return Lottie.asset(
      Assets.json.spalshScreenLoader.path,
      width: widget.size,
      height: widget.size,
      fit: BoxFit.contain,
    );
  }
}
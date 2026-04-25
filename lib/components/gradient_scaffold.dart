part of 'components.dart';

class GradientScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;
  final bool? resizeToAvoidBottomInset;
  final Widget? bottomNavigationBar;
  final Color? blobColor;

  const GradientScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.blobColor,
    this.resizeToAvoidBottomInset,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: appBar,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      bottomNavigationBar: bottomNavigationBar,
      body: SizedBox(
        height: context.height,
        width: context.width,
        child: Stack(
          children: [
            // Blob 1
            Positioned(
              top: 20,
              left: 203,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 222, sigmaY: 222),
                child: Opacity(
                  opacity: 0.35,
                  child: Container(
                    height: 237,
                    width: 237,
                    decoration: BoxDecoration(
                      color: blobColor ?? context.colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
            // Blob 2
            Positioned(
              top: 250,
              left: -96,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 222, sigmaY: 222),
                child: Opacity(
                  opacity: 0.35,
                  child: Container(
                    height: 237,
                    width: 237,
                    decoration: BoxDecoration(
                      color: recipeCategoryColor.lunch.withColorOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
            // Blob 3
            Positioned(
              bottom: -120,
              left: -73,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 222, sigmaY: 222),
                child: Opacity(
                  opacity: 0.35,
                  child: Container(
                    height: 237,
                    width: 237,
                    decoration: BoxDecoration(
                      color: recipeCategoryColor.lunch.withColorOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(
                top: appBar != null
                    ? MediaQuery.of(context).padding.top +
                    appBar!.preferredSize.height
                    : 0,
              ),
              child: body,
            ),
          ],
        ),
      ),
    );
  }
}
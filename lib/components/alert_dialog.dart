part of 'components.dart';

class AppAlertDialog extends StatelessWidget {
  static Future show({
    required BuildContext context,
    required String title,
    required String content,
    required String doneText,
    Color? doneTextColor,
    required void Function() onDone,
  }) {
    return showDialog(
      context: context,
      builder: (context) => AppAlertDialog(
        title: title,
        content: content,
        doneText: doneText,
        onDone: onDone,
        doneTextColor: doneTextColor,
      ),
    );
  }

  final String title;
  final String content;
  final String doneText;
  final Color? doneTextColor;
  final void Function() onDone;

  const AppAlertDialog({
    super.key,
    required this.title,
    required this.content,
    required this.doneText,
    this.doneTextColor,
    required this.onDone,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.all(Spacing.small),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: Spacing.small,
          top: Spacing.large,
          left: Spacing.large,
          right: Spacing.large,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: context.textTheme.titleLarge),
            Gap(Spacing.small),
            Text(content, style: context.textTheme.labelLarge),
            Gap(Spacing.normal),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => context.navigator.pop(),
                  child: Text(
                    "Cancel",
                    style: context.textTheme.labelLarge?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    context.navigator.pop();
                    onDone.call();
                  },
                  child: Text(
                    doneText,
                    style: context.textTheme.labelLarge?.copyWith(
                      color: context.colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

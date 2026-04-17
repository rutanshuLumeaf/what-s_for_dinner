part of 'components.dart';

class AlertMessage extends SnackBar {
  AlertMessage({
    super.key,
    required String title,
    String? description,
    required Icon icon,
    required Color? backgroundColor,
    required Color? foregroundColor,
    super.duration,
    super.width,
  }) : super(
         content: _AlertMessageContent(
           key: UniqueKey(),
           title: title,
           description: description,
           backgroundColor: backgroundColor,
           icon: icon,
           foregroundColor: foregroundColor,
         ),
         padding: EdgeInsets.zero,
         clipBehavior: Clip.hardEdge,
         behavior: SnackBarBehavior.floating,
       );
}

class _AlertMessageContent extends StatelessWidget {
  const _AlertMessageContent({
    super.key,
    required this.title,
    required this.description,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.icon,
  });

  final String title;
  final String? description;
  final Color? backgroundColor;
  final Icon icon;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final snackBarTheme = theme.snackBarTheme;
    final foregroundColor =
        this.foregroundColor ??
        snackBarTheme.contentTextStyle?.color ??
        colorScheme.onBackground;

    return Material(
      shape: snackBarTheme.shape,
      clipBehavior: Clip.hardEdge,
      color: colorScheme.background,
      child: Material(
        shape: snackBarTheme.shape,
        color: backgroundColor,
        child: Padding(
          padding: EdgeInsetsGeometry.fromSTEB(8, 8, 16, 8),
          child: Row(
            children: [
              Container(
                width: 4,
                decoration: BoxDecoration(
                  color: foregroundColor,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              const Gap(8),
              Expanded(
                child: Row(
                  children: [
                    icon,
                    Gap(Spacing.small),
                    Expanded(
                      flex: 5,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: 250),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: foregroundColor,
                              ),
                            ),
                            if (description != null && description!.isNotEmpty)
                              Text(
                                description!,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: foregroundColor,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: IconButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        },
                        icon: Icon(Icons.close,color: context.colorScheme.onPrimary,),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

part of 'components.dart';

class CommonBottomSheet extends StatelessWidget {
  final Widget icon;
  final String title;
  final String description;
  final String cancelLabel;
  final String confirmLabel;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final Color? confirmBackgroundColor;
  final Color? confirmTextColor;
  final bool isDelete;

  const CommonBottomSheet({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.cancelLabel = "Cancel",
    this.confirmLabel = "Confirm",
    this.onConfirm,
    this.onCancel,
    this.confirmBackgroundColor,
    this.confirmTextColor,
    this.isDelete = false,
  });

  static Future<T?> show<T>(
      BuildContext context, {
        required Widget icon,
        required String title,
        required String description,
        String cancelLabel = "Cancel",
        String confirmLabel = "Confirm",
        VoidCallback? onConfirm,
        VoidCallback? onCancel,
        Color? confirmBackgroundColor,
        Color? confirmTextColor,
        bool isDelete = false,
      }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CommonBottomSheet(
        icon: icon,
        title: title,
        description: description,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
        onConfirm: onConfirm,
        onCancel: onCancel,
        confirmBackgroundColor: confirmBackgroundColor,
        confirmTextColor: confirmTextColor,
        isDelete: isDelete,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(Spacing.small) +
          EdgeInsets.only(bottom: context.padding.bottom),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: ShapeBorderRadius.xLarge,
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.shadow.withColorOpacity(0.12),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Spacing.normal) +
            EdgeInsets.only(top: Spacing.small, bottom: Spacing.normal),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
          Container(
          height: 4,
          width: 60,
          decoration: BoxDecoration(
            color: context.colorScheme.surfaceContainerLow,
            borderRadius: ShapeBorderRadius.large,
          ),
        ),
            Gap(Spacing.xLarge),
            if (isDelete)
              Container(
                padding: EdgeInsets.all(Spacing.large),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.colorScheme.errorContainer,
                ),
                child: icon,
              )
            else
              icon,
            Gap(Spacing.normal),
            Text(
              title,
              style: context.textTheme.headlineSmall?.copyWith(
                color: context.colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
            Gap(Spacing.small),
            Text(
              description,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
            Gap(Spacing.xLarge),
            _BottomSheetActions(
              cancelLabel: cancelLabel,
              confirmLabel: confirmLabel,
              onCancel: onCancel,
              onConfirm: onConfirm,
              isDelete: isDelete,
              confirmBackgroundColor: confirmBackgroundColor,
              confirmTextColor: confirmTextColor,
            ),
          ],
        ),
      ),
    );
  }
}


class _BottomSheetActions extends StatelessWidget {
  final String cancelLabel;
  final String confirmLabel;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final bool isDelete;
  final Color? confirmBackgroundColor;
  final Color? confirmTextColor;

  const _BottomSheetActions({
    required this.cancelLabel,
    required this.confirmLabel,
    required this.isDelete,
    this.onConfirm,
    this.onCancel,
    this.confirmBackgroundColor,
    this.confirmTextColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 44,
            child: _CancelButton(
              label: cancelLabel,
              onCancel: onCancel,
            ),
          ),
        ),
        Gap(Spacing.normal),
        Expanded(
          child: SizedBox(
            height: 44,
            child: isDelete
                ? _DeleteConfirmButton(
              label: confirmLabel,
              onConfirm: onConfirm,
              backgroundColor: confirmBackgroundColor,
              textColor: confirmTextColor,
            )
                : _PrimaryConfirmButton(
              label: confirmLabel,
              onConfirm: onConfirm,
            ),
          ),
        ),
      ],
    );
  }
}


class _CancelButton extends StatelessWidget {
  final String label;
  final VoidCallback? onCancel;

  const _CancelButton({
    required this.label,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: () {
        context.navigator.pop();
        onCancel?.call();
      },
      style: FilledButton.styleFrom(
        backgroundColor: context.colorScheme.surfaceContainerLow,
      ),
      child: Text(
        label,
        style: context.textTheme.bodyLarge?.copyWith(
          color: context.colorScheme.surfaceTint,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}


class _DeleteConfirmButton extends StatelessWidget {
  final String label;
  final VoidCallback? onConfirm;
  final Color? backgroundColor;
  final Color? textColor;

  const _DeleteConfirmButton({
    required this.label,
    this.onConfirm,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: backgroundColor ?? context.colorScheme.onErrorContainer,
      ),
      onPressed: () {
        context.navigator.pop();
        onConfirm?.call();
      },
      child: Text(
        label,
        style: context.textTheme.bodyLarge?.copyWith(
          color: textColor ?? context.colorScheme.errorContainer,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}


class _PrimaryConfirmButton extends StatelessWidget {
  final String label;
  final VoidCallback? onConfirm;

  const _PrimaryConfirmButton({
    required this.label,
    this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return PrimaryButton(
      onTap: () {
        context.navigator.pop();
        onConfirm?.call();
      },
      child: Text(
        label,
        style: context.textTheme.bodyLarge?.copyWith(
          color: context.colorScheme.onPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
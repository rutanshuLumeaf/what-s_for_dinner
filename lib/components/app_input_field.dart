part of 'components.dart';

class AppInputField extends StatelessWidget {
  const AppInputField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.errorText,
    this.autoFocus = false,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.isDense = true,
    this.onFieldSubmitted,
    this.validator,
    this.prefixIcon,
    this.maxLength,
    this.suffixIcon,
    this.obscureText = false,
    this.maxLines = 1,
    this.minLines,
    this.readOnly = false,
    this.onTap,
    this.borderRadius,
    this.filled = false,
    this.fillColor,
    this.showBorder = true,
    this.textStyle,
    this.hintStyle,
    this.labelStyle,
    this.errorStyle,
    this.borderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.borderWidth,
  });

  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final String? errorText;

  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;

  final String? Function(String?)? validator;

  final Widget? prefixIcon;

  final Widget? suffixIcon;

  final bool obscureText;
  final bool readOnly;
  final bool autoFocus;
  final bool isDense;

  final int maxLines;
  final int? minLines;
  final int? maxLength;

  final VoidCallback? onTap;

  final BorderRadius? borderRadius;

  final bool filled;
  final Color? fillColor;
  final bool showBorder;

  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextStyle? labelStyle;
  final TextStyle? errorStyle;

  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;
  final double? borderWidth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    InputBorder underlineBorder(Color color) {
      return UnderlineInputBorder(
        borderSide: BorderSide(color: color, width: borderWidth ?? 1),
      );
    }

    OutlineInputBorder outlineBorder(Color color) {
      return OutlineInputBorder(
        borderRadius: borderRadius ?? ShapeBorderRadius.medium,
        borderSide: BorderSide(color: color, width: borderWidth ?? 1),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null) ...[
          Text(
            labelText!,
            style:
                labelStyle ??
                theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: context.colorScheme.onSurface,
                ),
          ),
        ],
        Gap(Spacing.small),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          obscureText: obscureText,
          autofocus: autoFocus,
          maxLength: maxLength,
          readOnly: readOnly,
          maxLines: maxLines,
          minLines: minLines,
          onChanged: onChanged,
          onFieldSubmitted: onFieldSubmitted,
          validator: validator,
          onTap: onTap,
          style: textStyle ?? theme.textTheme.bodyMedium,
          decoration: InputDecoration(
            hintText: hintText,
            errorText: errorText,
            isDense: isDense,
            hintStyle:
                hintStyle ??
                theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.surfaceTint,
                  fontWeight: FontWeight.w400,
                ),
            labelStyle:
                labelStyle ??
                theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
            errorStyle: errorStyle,
            prefixIcon: prefixIcon,
            suffixIcon: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Spacing.normal,
                vertical: Spacing.medium,
              ),
              child: suffixIcon,
            ),
            filled: true ?? filled,
            fillColor: context.colorScheme.surfaceContainer ?? fillColor,
            border: OutlineInputBorder(
              borderSide: BorderSide(
                color: context.colorScheme.surfaceContainerLow,
                width: borderWidth ?? 1,
              ),
              borderRadius: ShapeBorderRadius.xxLarge,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: context.colorScheme.surfaceContainerLow,
                width: borderWidth ?? 1,
              ),
              borderRadius: ShapeBorderRadius.xxLarge,
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: context.colorScheme.primary,
                width: borderWidth ?? 1,
              ),
              borderRadius: ShapeBorderRadius.xxLarge,
            ),
          ),
        ),

      ],
    );
  }
}

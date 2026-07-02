part of 'components.dart';

class AppDropdownField<T> extends StatelessWidget {
  const AppDropdownField({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.items,
    required this.onChanged,
    required this.valueListenable,
    this.barrierDismissible = true,
    this.selectedValue,
    this.validator,
    this.dropdownTextColor,

    this.hintStyle,
  });

  final String labelText;
  final String hintText;
  final List<DropdownItem<T>> items;
  final ValueChanged<T?> onChanged;
  final ValueListenable<T?> valueListenable;
  final bool barrierDismissible;
  final T? selectedValue;
  final String? Function(T?)? validator;
  final Color? dropdownTextColor;

  final TextStyle? hintStyle;

  @override
  Widget build(BuildContext context) {
    final Color effectiveDropdownTextColor =
        dropdownTextColor ?? context.colorScheme.onSurface;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          labelText,
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: context.colorScheme.onSurface,
          ),
        ),
        const Gap(Spacing.small),
        DropdownButtonHideUnderline(
          child: DropdownButtonFormField2<T>(
            isExpanded: true,
            barrierColor: context.colorScheme.shadow.withColorOpacity(0.5),
            validator: validator,

            hint: Text(
                  hintText,
                  style: hintStyle ??
                      context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.surfaceTint,
                        fontWeight: FontWeight.w400,
                      ),
                ),

            decoration: const InputDecoration(
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),

            selectedItemBuilder: (context) => items.map((item) {
              return Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  item.value.toString(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),

            items: items.map((item) {
              final isSelected = item.value == selectedValue;

              return DropdownItem<T>(
                value: item.value,
                height: item.height,
                child: Text(
                  item.value.toString(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: isSelected
                        ? context.colorScheme.primary
                        : effectiveDropdownTextColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),

            onChanged: onChanged,
            valueListenable: valueListenable,

            buttonStyleData: FormFieldButtonStyleData(
              height: 44,
              decoration: BoxDecoration(
                color: context.colorScheme.surfaceContainer,
                borderRadius: ShapeBorderRadius.xLarge,
              ),
            ),

            iconStyleData: IconStyleData(
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),

            dropdownStyleData: DropdownStyleData(
              decoration: BoxDecoration(
                color: context.colorScheme.surfaceContainer,
                borderRadius: ShapeBorderRadius.normal,
                boxShadow: [
                  BoxShadow(
                    color: context.colorScheme.shadow.withColorOpacity(0.12),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
            ),

            menuItemStyleData: const MenuItemStyleData(
              padding: EdgeInsets.symmetric(
                horizontal: Spacing.normal,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

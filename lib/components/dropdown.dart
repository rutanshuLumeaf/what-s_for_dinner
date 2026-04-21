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
  });

  final String labelText;
  final String hintText;
  final List<DropdownItem<T>> items;
  final ValueChanged<T?> onChanged;
  final ValueListenable<T?> valueListenable;
  final bool barrierDismissible;

  @override
  Widget build(BuildContext context) {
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
          child: DropdownButton2<T>(
            isExpanded: true,
            barrierColor: context.colorScheme.shadow.withColorOpacity(0.5),
            hint: Text(
              hintText,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w400,
              ),
            ),
            items: items,
            onChanged: onChanged,
            valueListenable: valueListenable,
            buttonStyleData: ButtonStyleData(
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
                    color:
                    context.colorScheme.shadow.withColorOpacity(0.12),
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
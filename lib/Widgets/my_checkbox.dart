import 'package:flutter/material.dart';

/// Position of the label relative to the checkbox.
enum LabelPosition { left, right }

/// A Material 3–styled checkbox with label, expanded tap target, theme-aware defaults,
/// optional overrides, and flexible label position.
class MyCheckbox extends StatelessWidget {
  /// Whether the checkbox is checked.
  final bool value;

  /// Called when the checkbox or label is tapped.
  final ValueChanged<bool?> onChanged;

  /// The label text to display next to the checkbox.
  final String label;

  /// Spacing between checkbox and label.
  final double spacing;

  /// Override for the checkbox fill color when selected.
  final Color? activeColor;

  /// Override for the checkbox border color when not selected.
  final Color? borderColor;

  /// Override for the label text color.
  final Color? textColor;

  /// If true, checkbox is tristate; otherwise, binary.
  final bool tristate;

  /// Position of the label relative to the checkbox.
  final LabelPosition labelPosition;

  const MyCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
    this.spacing = 4.0,
    this.activeColor,
    this.borderColor,
    this.textColor,
    this.tristate = false,
    this.labelPosition = LabelPosition.right,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final effectiveActive = activeColor ?? cs.primary;
    final effectiveBorder = borderColor ?? cs.onSurface.withValues(alpha: 0.6);
    final effectiveText = textColor ?? cs.onSurface;
    final textStyle =
        Theme.of(context).textTheme.labelMedium?.copyWith(color: effectiveText);

    Widget checkbox = Checkbox(
      value: value,
      tristate: tristate,
      onChanged: onChanged,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
      fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.selected)) {
          return effectiveActive;
        }
        return Colors.transparent;
      }),
      side: BorderSide(color: effectiveBorder, width: 2),
    );

    Widget text = Flexible(
      child: Text(
        label,
        style: textStyle,
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
      ),
    );

    List<Widget> rowChildren;
    if (labelPosition == LabelPosition.left) {
      rowChildren = [text, SizedBox(width: spacing), checkbox];
    } else {
      rowChildren = [checkbox, SizedBox(width: spacing), text];
    }

    return Semantics(
      container: true,
      label: label,
      child: InkWell(
        onTap: () => onChanged(!value),
        borderRadius: BorderRadius.circular(4),
        customBorder: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: rowChildren,
          ),
        ),
      ),
    );
  }
}

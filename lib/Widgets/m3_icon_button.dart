import 'package:flutter/material.dart';

class M3IconButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool rounded;

  final double minWidth;
  final double minHeight;

  /// Optional override for the button’s background color.
  final Color? backgroundColor;

  /// Optional override for the button’s border color.
  final Color? borderColor;

  /// Optional override for the button’s text color.
  final Color? textColor;

  const M3IconButton({
    required this.label,
    this.icon,
    this.onPressed,
    this.rounded = true,
    this.backgroundColor,
    this.borderColor,
    this.textColor,
    this.minWidth = 200,
    this.minHeight = 26,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bg = backgroundColor ?? cs.surface;
    final border = borderColor ?? cs.outline;
    final fg = textColor ?? cs.onSurface;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          minimumSize: Size(minWidth, minHeight),
          backgroundColor: bg,
          side: BorderSide(color: border, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          // override the foreground/text color
          foregroundColor: fg,
          textStyle: Theme.of(context)
              .textTheme
              .labelLarge
              ?.copyWith(color: fg, fontWeight: FontWeight.w600),
        ),
        child: icon != null
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 18),
                  const SizedBox(width: 8),
                  Text(label),
                ],
              )
            : Text(label),
      ),
    );
  }
}

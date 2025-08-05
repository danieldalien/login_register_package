import 'package:flutter/material.dart';

class GoogleSignInButton extends StatelessWidget {
  /// Called when the button is tapped.
  final VoidCallback onPressed;

  /// Text label shown next to the Google logo.
  final String text;

  /// Optional override for the button’s background color.
  final Color? backgroundColor;

  /// Optional override for the button’s border color.
  final Color? borderColor;

  /// Optional override for the button’s text color.
  final Color? textColor;

  final double minWidth;
  final double minHeight;

  const GoogleSignInButton({
    super.key,
    required this.onPressed,
    this.text = 'Sign in with Google',
    this.backgroundColor,
    this.borderColor,
    this.textColor,
    this.minWidth = 200,
    this.minHeight = 26,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bg = backgroundColor ?? cs.surface;
    final border = borderColor ?? cs.outline;
    final fg = textColor ?? cs.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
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
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/google_icon_nature.png',
              height: 24,
              width: 24,
              package: 'td_login_register',
            ),
            const SizedBox(width: 12),
            Text(text),
          ],
        ),
      ),
    );
  }
}

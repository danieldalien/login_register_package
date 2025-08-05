import 'package:flutter/material.dart';

class M3TextButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  const M3TextButton({
    required this.label,
    this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        alignment: Alignment.centerLeft,
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              decoration: TextDecoration.underline,
            ),
      ),
    );
  }
}

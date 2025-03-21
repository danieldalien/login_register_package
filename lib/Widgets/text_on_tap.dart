import 'package:flutter/material.dart';

class TextOnTap extends StatelessWidget {
  final Function()? onTap;
  final String text;
  final TextStyle textStyle;
  final EdgeInsets padding;
  const TextOnTap(
      {this.onTap,
      required this.text,
      this.textStyle = const TextStyle(color: Colors.black),
      this.padding = const EdgeInsets.only(left: 8.0),
      super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: padding,
        child: Row(
          children: [
            // Icon(Icons.help_outline, color: Colors.black), // Help icon
            const SizedBox(width: 8.0),
            Text(
              text,
              style: textStyle,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class Separator extends StatelessWidget {
  final String text;
  final double height;
  final double thickness;
  final Color color;

  const Separator(
      {required this.text,
      required this.height,
      required this.thickness,
      required this.color,
      super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Divider(
              height: height,
              thickness: thickness,
              color: color,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              text,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: color),
            ),
          ),
          Expanded(
            child: Divider(
              height: height,
              thickness: thickness,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

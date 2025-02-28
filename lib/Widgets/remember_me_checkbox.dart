import 'package:flutter/material.dart';

class RememberMeCheckbox extends StatelessWidget {
  final Function(bool? rememberMe) onRememberMe;
  final bool rememberMeCheckBoxValue;
  final EdgeInsets padding;
  final TextStyle textStyle;
  const RememberMeCheckbox(
      {required this.onRememberMe,
      required this.rememberMeCheckBoxValue,
      this.padding = const EdgeInsets.only(left: 8.0),
      this.textStyle = const TextStyle(color: Colors.black),
      super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      //crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: padding,
          child: Text(
            'RememberMe',
            style: textStyle,
          ),
        ),
        Checkbox(
          onChanged: (bool? value) {
            onRememberMe(value);
          },
          value: rememberMeCheckBoxValue,
        ),
      ],
    );
  }
}

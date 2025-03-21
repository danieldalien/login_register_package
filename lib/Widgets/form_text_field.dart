import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:td_login_register/Core/input_formatter.dart';
import 'package:td_login_register/Widgets/formular_input_widgets.dart';

class FormTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final bool obscureText;
  final bool autofocus;
  final RegExpInputFormatterType regExpInputFormatterType;
  final String? errorText;
  const FormTextField(
      {this.hintText = '',
      required this.controller,
      this.obscureText = false,
      this.autofocus = false,
      this.regExpInputFormatterType = RegExpInputFormatterType.none,
      this.errorText,
      super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: autofocus,
      style: const TextStyle(),
      obscureText: obscureText,
      onSubmitted: (_) {
        FocusScope.of(context).unfocus();
      },
      onTap: () {
        controller.selection =
            TextSelection(baseOffset: 0, extentOffset: controller.text.length);
      },
      inputFormatters: [
        FilteringTextInputFormatter.allow(
            InputFormatter.regExpCreator(regExpInputFormatterType)),
      ],
      keyboardType:
          InputFormatter.textInputTypeCreator(regExpInputFormatterType),
      decoration: InputDecoration(
        fillColor: Colors.grey.shade100,
        filled: true,
        hintText: hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        errorText: errorText,
      ),
    );
  }
}

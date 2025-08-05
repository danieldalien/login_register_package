import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:td_login_register/Core/input_formatter.dart';
import 'package:td_login_register/Widgets/formular_input_widgets.dart';

/// A Material 3–styled text field with input formatting, theming, and validation support.
class FormTextField extends StatefulWidget {
  /// The hint text to display when the field is empty.
  final String hintText;
  final String labelText;

  /// Controller for the text field.
  final TextEditingController controller;

  /// Whether the text should be obscured (e.g., for passwords).
  final bool obscureText;

  /// Whether to autofocus this field.
  final bool autofocus;

  /// The type of input formatter to apply.
  final RegExpInputFormatterType regExpInputFormatterType;

  /// Optional error text to display below the field.
  final String? errorText;

  const FormTextField({
    super.key,
    this.hintText = '',
    this.labelText = '',
    required this.controller,
    this.obscureText = false,
    this.autofocus = false,
    this.regExpInputFormatterType = RegExpInputFormatterType.none,
    this.errorText,
  });

  @override
  State<FormTextField> createState() => _FormTextFieldState();
}

class _FormTextFieldState extends State<FormTextField> {
  late bool _obscure;
  @override
  void initState() {
    super.initState();
    _obscure = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: colorScheme.outline),
    );

    return TextFormField(
      controller: widget.controller,
      autofocus: widget.autofocus,
      obscureText: _obscure, //widget.obscureText,
      style: Theme.of(context).textTheme.bodyLarge,
      cursorColor: colorScheme.primary,
      keyboardType:
          InputFormatter.textInputTypeCreator(widget.regExpInputFormatterType),
      inputFormatters: [
        FilteringTextInputFormatter.allow(
          InputFormatter.regExpCreator(widget.regExpInputFormatterType),
        ),
      ],
      decoration: InputDecoration(
        hintText: widget.hintText,
        labelText: widget.labelText,
        filled: true,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        fillColor: colorScheme.surfaceContainerHighest,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        errorBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: colorScheme.error, width: 2),
        ),
        focusedErrorBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: colorScheme.error, width: 2),
        ),
        suffixIcon: widget.obscureText
            ? IconButton(
                icon: Icon(
                  _obscure ? Icons.visibility_off : Icons.visibility,
                  color: colorScheme.onSurfaceVariant,
                ),
                onPressed: () => setState(() => _obscure = !_obscure),
              )
            : null,
        errorText: widget.errorText,
        hintStyle: Theme.of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(color: colorScheme.onSurfaceVariant),
      ),
      onFieldSubmitted: (_) => FocusScope.of(context).unfocus(),
      onTap: () {
        widget.controller.selection = TextSelection(
          baseOffset: 0,
          extentOffset: widget.controller.text.length,
        );
      },
    );
  }
}

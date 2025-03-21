import 'package:flutter/widgets.dart';
import 'package:td_login_register/Widgets/formular_input_widgets.dart';

class InputFormatter {
  ///
  /// Creates a regular expression based on the given [regExpInputFormatterType].
  ///
  /// The [regExpInputFormatterType] determines the type of input that the regular expression will validate.
  /// - [RegExpInputFormatterType.onlyIntegers]: Validates only integers.
  /// - [RegExpInputFormatterType.onlyDouble]: Validates only double values.
  /// - [RegExpInputFormatterType.onlyLetters]: Validates only letters.
  /// - [RegExpInputFormatterType.onlyPrice]: Validates only price values with up to 2 decimal places.
  /// - [RegExpInputFormatterType.onlyEmail]: Validates only email addresses.
  /// - [RegExpInputFormatterType.onlyPhoneNumber]: Validates only phone numbers.
  /// - [RegExpInputFormatterType.onlyPassword]: Validates only passwords.
  ///
  /// Returns the regular expression that matches the specified input type.
  ///
  static RegExp regExpCreator(
      RegExpInputFormatterType regExpInputFormatterType) {
    switch (regExpInputFormatterType) {
      case RegExpInputFormatterType.onlyIntegers:
        return RegExp(r'^[0-9]*$');
      case RegExpInputFormatterType.onlyDouble:
        return RegExp(r'^\d*(\.\d*)?$');
      case RegExpInputFormatterType.onlyLetters:
        return RegExp(r'^[a-zA-Z]*$');
      case RegExpInputFormatterType.onlyPrice:
        return RegExp(r'^\d*(\.\d{0,2})?$');
      case RegExpInputFormatterType.onlyEmail:
        return RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
      case RegExpInputFormatterType.onlyPhoneNumber:
        return RegExp(r'^\+?[0-9]*$');
      case RegExpInputFormatterType.onlyPassword:
        return RegExp(r'^[a-zA-Z0-9]*$');
      default:
        return RegExp(r'.*'); // any character
    }
  }

  ///
  /// Returns the appropriate [TextInputType] based on the given [regExpInputFormatterType].
  ///
  /// The [regExpInputFormatterType] parameter determines the type of input formatter to be used.
  /// The function maps each [regExpInputFormatterType] to the corresponding [TextInputType].
  /// If the [regExpInputFormatterType] is not recognized, it defaults to [TextInputType.text].
  ///
  static TextInputType textInputTypeCreator(
      RegExpInputFormatterType regExpInputFormatterType) {
    switch (regExpInputFormatterType) {
      case RegExpInputFormatterType.onlyIntegers:
        return TextInputType.number;
      case RegExpInputFormatterType.onlyDouble:
        return TextInputType.number;
      case RegExpInputFormatterType.onlyLetters:
        return TextInputType.text;
      case RegExpInputFormatterType.onlyPrice:
        return TextInputType.number;
      case RegExpInputFormatterType.onlyEmail:
        return TextInputType.emailAddress;
      case RegExpInputFormatterType.onlyPhoneNumber:
        return TextInputType.phone;
      case RegExpInputFormatterType.onlyPassword:
        return TextInputType.text;
      default:
        return TextInputType.text;
    }
  }
}

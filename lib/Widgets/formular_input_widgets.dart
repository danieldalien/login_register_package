import 'package:flutter/material.dart';
import 'package:csc_picker/csc_picker.dart';
import 'package:flutter/services.dart';

enum RegExpInputFormatterType {
  onlyIntegers,
  onlyDouble,
  onlyLetters,
  onlyPrice,
  onlyEmail,
  onlyPhoneNumber,
  onlyPassword,
  none,
}

class MyFormularInputWidgets {

  /// Creates a text field widget for a form.
  ///
  /// The [hintText] parameter is required and specifies the text to display as a hint in the text field.
  /// The [controller] parameter is required and specifies the controller for the text field.
  /// The [obscureText] parameter is optional and specifies whether the text should be obscured (e.g., for password fields).
  /// The [autofocus] parameter is optional and specifies whether the text field should be automatically focused when the widget is first built.
  /// The [regExpInputFormatterType] parameter is optional and specifies the type of input formatter to use for the text field.
  /// The [errorText] parameter is optional and specifies the error text to display below the text field.
  ///
  /// Returns a [TextField] widget with the specified properties.
  static formTextField({
    required String hintText,
    required TextEditingController controller,
    bool obscureText = false,
    bool autofocus = false,
    RegExpInputFormatterType regExpInputFormatterType = RegExpInputFormatterType.none,
    String? errorText,
  }) {
    return TextField(
      controller: controller,
      autofocus: autofocus,
      style: const TextStyle(),
      obscureText: obscureText,
      onTap: () {
        controller.selection = TextSelection(baseOffset: 0, extentOffset: controller.text.length);
      },
      inputFormatters: [
        FilteringTextInputFormatter.allow(regExpCreator(regExpInputFormatterType)),
      ],
      keyboardType: textInputTypeCreator(regExpInputFormatterType),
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

  /// A widget that displays a country selector dropdown.
  ///
  /// The [myCountrySelector] widget is used to select a country from a dropdown list.
  /// It provides options to customize the appearance of the dropdown, such as the border radius,
  /// whether to show the country flag, and the label text.
  ///
  /// The [countryValue] parameter is the currently selected country value.
  /// The [onCountryChanged] parameter is a callback function that is called when the selected country changes.
  /// The [label] parameter is the label text to display before the dropdown.
  /// The [borderRadius] parameter is the border radius of the dropdown container.
  /// The [showCountryFlag] parameter determines whether to show the country flag next to the dropdown.
  ///
  static Widget myCountrySelector({
    required String countryValue,
    required Function(String) onCountryChanged,
    String label = 'Country',
    double borderRadius = 10,
    bool showCountryFlag = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
        color: Colors.grey.shade100,
        border: Border.all(
          color: const Color.fromARGB(255, 133, 133, 133),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text(
              '$label: ',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black,
                //fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: CSCPicker(
                flagState: showCountryFlag ? CountryFlag.ENABLE : CountryFlag.DISABLE,
                disabledDropdownDecoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
                  color: Colors.grey.shade100,
                ),
                dropdownDecoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
                  color: Colors.grey.shade100,
                ),
                dropdownHeadingStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
                countrySearchPlaceholder: 'Search Country',
                showCities: false,
                showStates: false,
                currentCountry: 'Germany',
                //searchBarRadius: 50,
                countryDropdownLabel: countryValue,
                defaultCountry: CscCountry.Germany,
                onCountryChanged: (value) {
                  
                  onCountryChanged(value);
                },
                onStateChanged: (value) {
                  
                },
                onCityChanged: (value) {
                  
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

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
  static RegExp regExpCreator(RegExpInputFormatterType regExpInputFormatterType) {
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
  static TextInputType textInputTypeCreator(RegExpInputFormatterType regExpInputFormatterType) {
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


  static Widget myCheckbox ({

    required bool value,
    required Function(bool?) onChanged,
    String? label,
    Color borderColor = Colors.grey,
    Color textColor = Colors.black, 
  }) {
    return Row(
      children: [
        Checkbox(
          
          value: value,
          visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          side:  BorderSide(color: borderColor , width:0.68),
          onChanged: onChanged,
        ),
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(left:7),
            child: Text(label ?? '' , style: TextStyle( color:textColor, fontSize: 12), overflow:TextOverflow.ellipsis, maxLines: 2, softWrap: true,)
          ),
        ),
        
      ],
    );
  }
}

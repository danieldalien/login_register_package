import 'package:flutter/material.dart';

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
              child: Container(),
            ),
          ),
        ],
      ),
    );
  }

  ///
  static Widget myCheckbox({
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
          side: BorderSide(color: borderColor, width: 0.68),
          onChanged: onChanged,
        ),
        Expanded(
          child: Container(
              margin: const EdgeInsets.only(left: 7),
              child: Text(
                label ?? '',
                style: TextStyle(color: textColor, fontSize: 12),
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                softWrap: true,
              )),
        ),
      ],
    );
  }
}

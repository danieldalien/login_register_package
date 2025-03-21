import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:td_login_register/Design/my_colors.dart';

class MyButtons {
  /// This function returns a CupertinoButton with border and Icon.
  static Widget cupertinoIconButton({
    required VoidCallback onPressed,
    required IconData? icon,
    required String text,
    double marginValue = 90.0,
    Color borderColor = MyColors.buttonBorderColor,
    Color textColor = MyColors.buttonTextColor,
    Color buttonColor = MyColors.buttonBackgroundColor,
    Color iconColor = MyColors.buttonIconColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: borderColor,
          width: 0.5,
        ),
      ),
      margin: EdgeInsets.symmetric(horizontal: marginValue),
      //padding: EdgeInsets.only(left: 10, right: 10),
      child: CupertinoButton(
        color: buttonColor,
        //padding: const EdgeInsets.all(20),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: iconColor,
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: textColor),
            ),
          ],
        ),
      ),
    );
  }

  ///
  static Widget dialogElevatedButton({
    required VoidCallback? onPressed,
    required String text,
    required BuildContext context,
    Color backgroundColor = MyColors.buttonBackgroundColor,
    Color borderColor = MyColors.buttonBorderColor,
    Color textColor = MyColors.buttonTextColor,
    double fontSize = 14,
  }) {
    return ElevatedButton(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(backgroundColor),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(
              color: borderColor,
              width: 2,
            ),
          ),
        ),
      ),
      onPressed: onPressed ?? Navigator.of(context).pop,
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

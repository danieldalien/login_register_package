import 'package:flutter/material.dart';
import 'package:td_login_register/Widgets/buttons.dart';

class MyDialogs {
  ///
  /// Displays an error dialog with the specified [title] and [message].
  ///
  /// The [iconData] and [iconColor] parameters can be used to customize the icon displayed in the dialog.
  /// The [onPressed] parameter is a callback function that will be called when the "OK" button is pressed.
  /// The [borderColor] parameter is used to customize the border color of the dialog.
  /// The [buttonText] parameter is used to customize the text of the "OK" button.
  ///
  static Future<void> errorDialog({
    required BuildContext context,
    required String title,
    required String message,
    IconData iconData = Icons.error_outline,
    Color iconColor = Colors.red,
    VoidCallback? onPressed,
    Color borderColor = Colors.red,
    String buttonText = 'OK',
  }) async {
    onPressed ??= () => Navigator.of(context).pop();
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.35,
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.0),
              border: Border.all(
                color: borderColor,
                width: 2.0,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  iconData,
                  color: iconColor,
                  size: 48.0,
                ),
                const SizedBox(height: 16.0),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14.0,
                  ),
                ),
                const SizedBox(height: 16.0),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(),
                      Expanded(
                        child: MyButtons.dialogElevatedButton(
                            text: 'Ok', context: context, onPressed: onPressed),
                      ),
                      Container(),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  static Future<void> errorDialogTwoButtons({
    required BuildContext context,
    required String title,
    required String message,
    IconData iconData = Icons.error_outline,
    Color iconColor = Colors.red,
    VoidCallback? onPressedLeft,
    VoidCallback? onPressedRight,
    Color borderColor = Colors.red,
    String buttonTextLeft = 'OK',
    String buttonTextRight = 'Cancel',
  }) async {
    onPressedRight ??= () => Navigator.of(context).pop();
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.35,
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.0),
              border: Border.all(
                color: borderColor,
                width: 2.0,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  iconData,
                  color: iconColor,
                  size: 48.0,
                ),
                const SizedBox(height: 16.0),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14.0,
                  ),
                ),
                const SizedBox(height: 16.0),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: MyButtons.dialogElevatedButton(
                            text: buttonTextLeft,
                            context: context,
                            onPressed: onPressedLeft),
                      ),
                      Container(),
                      Expanded(
                        child: MyButtons.dialogElevatedButton(
                            text: buttonTextRight,
                            context: context,
                            onPressed: onPressedRight),
                      ),
                      //Container(),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  ///
  static Future<void> infoDialog({
    required BuildContext context,
    required String title,
    required String message,
    IconData iconData = Icons.info_outline,
    Color iconColor = Colors.amber,
    VoidCallback? onPressed,
    Color borderColor = Colors.amber,
    String buttonText = 'OK',
  }) async {
    onPressed ??= () => Navigator.of(context).pop();
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.35,
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.0),
              border: Border.all(
                color: borderColor,
                width: 2.0,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  iconData,
                  color: iconColor,
                  size: 48.0,
                ),
                const SizedBox(height: 16.0),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14.0,
                  ),
                ),
                const SizedBox(height: 16.0),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(),
                      Expanded(
                        child: MyButtons.dialogElevatedButton(
                            text: 'Ok', context: context, onPressed: onPressed),
                      ),
                      Container(),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  ///
  static Future loadingDialog(BuildContext context, String message) async {
    return await showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Container(
              width: MediaQuery.of(context).size.width * 0.35,
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.0),
                border: Border.all(
                  color: Colors.blue,
                  width: 0.0,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 16.0),
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16.0),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14.0,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                ],
              ),
            ),
          );
        });
  }
}

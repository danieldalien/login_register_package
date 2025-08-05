import 'package:flutter/material.dart';
import 'package:td_login_register/Widgets/buttons.dart';
import 'package:td_login_register/Widgets/m3_icon_button.dart';

class MyDialogs {
  static Future<void> showErrorDialog({
    required BuildContext context,
    required String title,
    required String message,
    IconData icon = Icons.error_outline,
    Color? iconColor,
    VoidCallback? onPressed,
    String okButtonText = 'OK',
    bool barrierDismissible = false,
  }) {
    onPressed ??= () => Navigator.of(context).pop();
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return showDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (_) => AlertDialog(
        // M3 dialog shape & background
        backgroundColor: cs.surface,
        surfaceTintColor: cs.surfaceTint,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        // Optional icon slot in M3 AlertDialog
        icon: Icon(
          icon,
          size: 48,
          color: iconColor ?? cs.error,
        ),
        iconPadding: const EdgeInsets.only(top: 16),
        titlePadding: const EdgeInsets.fromLTRB(24, 0, 24, 0),
        contentPadding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
        actionsPadding:
            const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        title: Text(
          title,
          style:
              theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        content: Text(
          message,
          style: theme.textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              // Use the error container to signal “this is an error”
              backgroundColor: cs.errorContainer,
              foregroundColor: cs.onErrorContainer,
              minimumSize: const Size(96, 40),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(okButtonText),
          ),
        ],
      ),
    );
  }

  static Future<void> showInfoDialog({
    required BuildContext context,
    required String title,
    required String message,
    IconData icon = Icons.info_outline,
    Color? iconColor,
    VoidCallback? onPressed,
    String okButtonText = 'OK',
    bool barrierDismissible = true,
  }) {
    onPressed ??= () => Navigator.of(context).pop();
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return showDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (_) => AlertDialog(
        backgroundColor: cs.surface,
        surfaceTintColor: cs.surfaceTint,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        icon: Icon(
          icon,
          size: 48,
          color: iconColor ?? cs.primary,
        ),
        iconPadding: const EdgeInsets.only(top: 16),
        titlePadding: const EdgeInsets.fromLTRB(24, 0, 24, 0),
        contentPadding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
        actionsPadding:
            const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        title: Text(
          title,
          style:
              theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        content: Text(
          message,
          style: theme.textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              backgroundColor: cs.primaryContainer,
              foregroundColor: cs.onPrimaryContainer,
              minimumSize: const Size(96, 40),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(okButtonText),
          ),
        ],
      ),
    );
  }

  static Future<void> showErrorDialogTwoButtons({
    required BuildContext context,
    required String title,
    required String message,
    IconData icon = Icons.error_outline,
    Color? iconColor,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    String confirmText = 'OK',
    String cancelText = 'Cancel',
    bool barrierDismissible = false,
  }) {
    onCancel ??= () => Navigator.of(context).pop();
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return showDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (_) => AlertDialog(
        backgroundColor: cs.surface,
        surfaceTintColor: cs.surfaceTint,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),

        // Top icon
        icon: Icon(
          icon,
          size: 48,
          color: iconColor ?? cs.error,
        ),
        iconPadding: const EdgeInsets.only(top: 16),

        // Title
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),

        // Message
        content: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
        ),

        // Buttons
        actionsAlignment: MainAxisAlignment.center,
        actionsPadding:
            const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        actions: [
          // Cancel = secondary
          TextButton(
            onPressed: onCancel,
            child: Text(cancelText),
            style: TextButton.styleFrom(
              foregroundColor: cs.onSurfaceVariant,
              minimumSize: const Size(80, 40),
            ),
          ),

          // Confirm = destructive primary
          FilledButton(
            onPressed: onConfirm,
            style: FilledButton.styleFrom(
              backgroundColor: cs.errorContainer,
              foregroundColor: cs.onErrorContainer,
              minimumSize: const Size(80, 40),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(confirmText),
          ),
        ],
      ),
    );
  }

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
                        child: M3IconButton(
                          label: 'Ok',
                          icon: Icons.check,
                          onPressed: onPressed,
                        ),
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

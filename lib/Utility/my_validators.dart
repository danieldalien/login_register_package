import 'package:td_login_register/Model/error_model.dart';

class MyValidators {
  /// Validates the password by checking its length and matching it with the password verification.
  ///
  /// Returns an error message if the password is empty, less than 6 characters long, or does not match the verification password.
  /// Returns null if the password is valid.
  static ErrorMessageModel? validatePassword(
      String password, String passwordVerification) {
    String? errorMessage;
    if (password.isEmpty) {
      errorMessage = 'Please enter your password';
    } else if (password.length < 6) {
      errorMessage = 'Password must be at least 6 characters long';
    } else if (password != passwordVerification) {
      errorMessage = 'Passwords do not match';
    }
    if (errorMessage != null) {
      return ErrorMessageModel.uniqueError('Invalid Password', errorMessage);
    }
    return null;
  }

  /// Validates that a field is not empty.
  ///
  /// Returns an error message if the [value] is empty, otherwise returns null.
  /// The [fieldName] parameter is used in the error message to indicate which field is empty.
  static ErrorMessageModel? validateFieldNotEmty(
      String value, String fieldName) {
    if (value.isEmpty) {
      return ErrorMessageModel.uniqueError(
          'Invalid $fieldName', 'Please enter your $fieldName');
    }
    return null; // Indicates no error
  }

  /// Validates the given email address.
  ///
  /// Returns an error message if the email is empty or not in a valid format.
  /// Otherwise, returns null.
  static ErrorMessageModel? validateEmail(String email) {
    String? errorMessage;

    if (email.isEmpty) {
      errorMessage = 'Please enter your email';
    } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      errorMessage = 'Please enter a valid email';
    }
    if (errorMessage != null) {
      return ErrorMessageModel.uniqueError('Invalid Email', errorMessage);
    }

    return null;
  }

  /// Validates if a given [key] is a valid Firebase key.
  ///
  /// A valid Firebase key should not contain any of the following characters:
  /// - $, #, [, ], / (forward slash)
  /// - ASCII control characters (0-31 and 127)
  /// We dont look for . (dot) because it will be transformed later to a comma, when used as a key for firebase.
  /// I use the email as key because it is unique and i can use firebase auth to get the email and
  /// only read one entry of the realtime database AppUser instead of reading all and then filter for a field.
  /// Returns a [String] error message if the key contains any invalid characters,
  /// otherwise returns null.
  static ErrorMessageModel? isValidFirebaseKey(String key) {
    // Regular expression to match any of the invalid characters
    // or ASCII control characters (0-31 and 127).
    RegExp invalidCharsRegex = RegExp(r'[\$\#\[\]\/\x00-\x1F\x7F]');
    String? errorMessage;

    // Returns true if the key does NOT contain any of the invalid characters
    // (i.e., if the regex does not find a match).
    // Returns false otherwise (i.e., if any invalid character is found).
    if (invalidCharsRegex.hasMatch(key)) {
      errorMessage =
          'Your Email contains invalid characters like \$, #, [, ], /, or control characters';
    }

    if (errorMessage != null) {
      return ErrorMessageModel.uniqueError('Invalid Email', errorMessage);
    }

    return null;
  }
}

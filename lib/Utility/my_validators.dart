/// This class is used to validate the input fields in the application.
/// It contains static methods that can be used to validate the input fields.
/// the return type of the methods is a [String] that contains the error message if the input is not valid.
/// If the input is valid, the method returns null.

class MyValidators {

  /// Validates the password by checking its length and matching it with the password verification.
  ///
  /// Returns an error message if the password is empty, less than 6 characters long, or does not match the verification password.
  /// Returns null if the password is valid.
  static String? validatePassword(String password, String passwordVerification) {
    if (password.isEmpty) {
      return 'Please enter your password';
    } else if (password.length < 6) {
      return 'Password must be at least 6 characters long';
    } else if (password != passwordVerification) {
      return 'Passwords do not match';
    }
    return null;
  }

  /// Validates that a field is not empty.
  ///
  /// Returns an error message if the [value] is empty, otherwise returns null.
  /// The [fieldName] parameter is used in the error message to indicate which field is empty.
  static String? validateFieldNotEmty(String value, String fieldName) {
    if (value.isEmpty) return 'Please enter your $fieldName';
    // Add more specific validations here if needed
    return null; // Indicates no error
  }

  /// Validates the given email address.
  ///
  /// Returns an error message if the email is empty or not in a valid format.
  /// Otherwise, returns null.
  static String? validateEmail(String email) {
    if (email.isEmpty) {
      return 'Please enter your email';
    } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      return 'Please enter a valid email';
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
  static String? isValidFirebaseKey(String key) {
    // Regular expression to match any of the invalid characters
    // or ASCII control characters (0-31 and 127).
    RegExp invalidCharsRegex = RegExp(r'[\$\#\[\]\/\x00-\x1F\x7F]');
    
    // Returns true if the key does NOT contain any of the invalid characters
    // (i.e., if the regex does not find a match).
    // Returns false otherwise (i.e., if any invalid character is found).
    if(invalidCharsRegex.hasMatch(key)) {
      return 'Contains invalid characters like \$, #, [, ], /, or control characters';
    }
    return null;
  }
  


}

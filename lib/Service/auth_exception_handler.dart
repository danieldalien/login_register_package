import 'package:firebase_auth/firebase_auth.dart';
import 'package:td_login_register/Enum/auth_result_status.dart';
import 'package:td_login_register/Model/error_model.dart';

class AuthExceptionHandler {
  ///
  static AuthResultStatus handleException(FirebaseAuthException e) {
    AuthResultStatus status;
    switch (e.code) {
      case "ERROR_INVALID_EMAIL":
        status = AuthResultStatus.invalidEmail;
        break;
      case "ERROR_WRONG_PASSWORD":
        status = AuthResultStatus.wrongPassword;
        break;
      case "ERROR_USER_NOT_FOUND":
        status = AuthResultStatus.userNotFound;
        break;
      case "ERROR_USER_DISABLED":
        status = AuthResultStatus.userDisabled;
        break;
      case "ERROR_TOO_MANY_REQUESTS":
        status = AuthResultStatus.tooManyRequests;
        break;
      case "ERROR_OPERATION_NOT_ALLOWED":
        status = AuthResultStatus.operationNotAllowed;
        break;
      case "ERROR_EMAIL_ALREADY_IN_USE":
        status = AuthResultStatus.emailAlreadyExists;
        break;
      case "GOOGLE_SIGN_IN_FAILED":
        status = AuthResultStatus.googleSignInFailed;
        break;
      default:
        status = AuthResultStatus.undefined;
    }
    return status;
  }

  ///
  /// Accepts AuthExceptionHandler.errorType
  ///
  static ErrorMessageModel generateExceptionMessage(
      AuthResultStatus exceptionCode) {
    String errorMessage;
    String title;
    switch (exceptionCode) {
      case AuthResultStatus.invalidEmail:
        title = "Invalid Email";
        errorMessage = "Your email address appears to be malformed.";
        break;
      case AuthResultStatus.wrongPassword:
        title = "Wrong Password";
        errorMessage = "Your password is wrong.";
        break;
      case AuthResultStatus.userNotFound:
        title = "User Not Found";
        errorMessage = "User with this email doesn't exist.";
        break;
      case AuthResultStatus.userDisabled:
        title = "User Disabled";
        errorMessage = "User with this email has been disabled.";
        break;
      case AuthResultStatus.tooManyRequests:
        title = "Too Many Requests";
        errorMessage = "Too many requests. Try again later.";
        break;
      case AuthResultStatus.operationNotAllowed:
        title = "Operation Not Allowed";
        errorMessage = "Signing in with Email and Password is not enabled.";
        break;
      case AuthResultStatus.emailAlreadyExists:
        title = "Email Already Exists";
        errorMessage =
            "The email has already been registered. Please login or reset your password.";
        break;
      case AuthResultStatus.googleSignInFailed:
        title = "Google Sign In Failed";
        errorMessage =
            "There was a problem with Google Sign, please try again.";
        break;
      default:
        title = "Undefined Error";
        errorMessage = "An undefined Error happened.";
    }

    return ErrorMessageModel.uniqueError(title, errorMessage);
  }
}

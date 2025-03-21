import 'package:td_login_register/Enum/message_type.dart';
import 'package:td_login_register/Model/error_model.dart';

class ErrorList {
  static List<ErrorMessageModel> errorList = [
    ErrorMessageModel(
      code: '1',
      title: 'Email not verified',
      message:
          'Email is not verified, sent verification link again? (Check your spam folder)',
      messageType: MessageType.warning,
    ),
    ErrorMessageModel(
      code: '2',
      title: 'No user found',
      message: 'No user found for that email.',
      messageType: MessageType.error,
    ),
    ErrorMessageModel(
      code: '3',
      title: 'Wrong password',
      message: 'Wrong password provided for that user.',
      messageType: MessageType.error,
    ),
    ErrorMessageModel(
      code: '4',
      title: 'Check your emails',
      message:
          'We sent you a link to verify your Email, this can take a moment, please check also your spam folder.',
      messageType: MessageType.info,
    ),
    ErrorMessageModel(
      code: '5',
      title: 'Email already in use',
      message: 'The email address is already in use by another account.',
      messageType: MessageType.error,
    ),
    ErrorMessageModel(
      code: '6',
      title: 'Weak password',
      message: 'The password provided is too weak.',
      messageType: MessageType.error,
    ),
    ErrorMessageModel(
      code: '7',
      title: 'User not found',
      message: 'No user found for that email.',
      messageType: MessageType.error,
    ),
    ErrorMessageModel(
      code: '8',
      title: 'Check your emails',
      message: 'We sent you a link to reset your password.',
      messageType: MessageType.error,
    ),
  ];

  static ErrorMessageModel getErrorMessage(String code) {
    return errorList.firstWhere((element) => element.code == code);
  }
}

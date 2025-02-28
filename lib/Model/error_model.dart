import 'package:td_login_register/Enum/message_type.dart';

class ErrorMessageModel {
  final String code;
  final String title;
  final String message;
  final MessageType messageType;

  ErrorMessageModel({
    required this.code,
    required this.title,
    required this.message,
    required this.messageType,
  });

  factory ErrorMessageModel.fromJson(Map<String, dynamic> json) {
    return ErrorMessageModel(
      code: json['code'],
      title: json['title'],
      message: json['message'],
      messageType: MessageType.fromString(json['messageType']),
    );
  }
  static final String uniqueCode = '-1';

  ErrorMessageModel.empty()
      : code = uniqueCode,
        title = '',
        message = '',
        messageType = MessageType.unknown;

  ErrorMessageModel.uniqueError(this.title, this.message)
      : code = uniqueCode,
        messageType = MessageType.error;

  ErrorMessageModel.uniqueWarning(this.title, this.message)
      : code = uniqueCode,
        messageType = MessageType.warning;

  ErrorMessageModel.uniqueSuccess(this.title, this.message)
      : code = uniqueCode,
        messageType = MessageType.success;

  ErrorMessageModel.uniqueInfo(this.title, this.message)
      : code = uniqueCode,
        messageType = MessageType.info;
}

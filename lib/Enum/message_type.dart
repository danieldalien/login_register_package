enum MessageType {
  error('error'),
  success('success'),
  warning('warning'),
  info('info'),
  unknown('unknown');

  final String value;
  const MessageType(this.value);

  static MessageType fromString(String value) {
    switch (value) {
      case 'error':
        return MessageType.error;
      case 'success':
        return MessageType.success;
      case 'warning':
        return MessageType.warning;
      case 'info':
        return MessageType.info;
      case 'unknown':
        return MessageType.unknown;
      default:
        return MessageType.info;
    }
  }
}

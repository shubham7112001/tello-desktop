import 'dart:developer';

class CustomError implements Exception {
  final String message;
  final StackTrace? stackTrace;

  CustomError(this.message, [this.stackTrace]);

  String errorLog() {
    log("CustomError Message");
    return 'CustomError: $message';
  }
}


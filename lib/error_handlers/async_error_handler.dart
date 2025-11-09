import 'dart:developer';
import 'package:devlog/error_handlers/cutom_error_class.dart';

class AsyncErrorHandler {
  static Future<T> asynErrorHandler<T>(Future<T> Function() function) async {
    try {
      return await function();
    } catch (error, stackTrace) {
      // Log or handle the error as needed
      log('Error Occurred: $error');
      log('Stack Trace: $stackTrace');

      // return  CustomError("Something went wrong");
      
      // Optionally, throw a custom error for consistent error handling
      throw CustomError('An error occurred during the asynchronous operation', stackTrace).errorLog();
    }
  }
}

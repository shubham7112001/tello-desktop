import 'dart:developer';

import 'package:devlog/globals/api_type.dart';
import 'package:devlog/globals/global.dart';
import 'package:devlog/globals/status_code.dart';
import 'package:devlog/models/api_response.dart';
import 'package:devlog/models/failure_model.dart';
import 'package:dio/dio.dart';
class MainApiHelper{

static Future<ApiResponse> apiCall({required String url, Map<String, dynamic>? data, String? apiType}) async {
    try {
      final dio = Dio();
      var headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        "Authorization" : "Bearer ${AppGlobals.authToken}"
      };


      var response = await dio.request(
        url,
        data: data,
        options: Options(
          followRedirects: false,
          maxRedirects: 0,
          validateStatus: (status) => status! < 500,
          method: apiType ?? ApiType.get.method,
          headers: headers,
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
          ),
      );

      // log(response.statusMessage.toString());

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        
        return ApiResponse(
          data : response.data
        );
      } else {
        // Handle error response
        final errorModel = FailureModel(
          statusCode: response.statusCode,
          message: response.statusMessage ?? "Something went wrong",
        );
        return ApiResponse(
          error: errorModel
        );
      }
    } on DioException catch (e) {
      
      final errorMsg = handleDioError(e);
      final errorModel = FailureModel(
        statusCode: e.response?.statusCode,
        message: errorMsg,
      );
      return ApiResponse(
          error: errorModel
        );
    } catch (e) {
      // Handle other exceptions
      final errorModel = FailureModel(message: e.toString());
      return ApiResponse(
          error: errorModel
        );
    }
  }


   static String handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return "Timeout occurred while sending or receiving";
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        if(statusCode!=null) {
          return StatusCodeExtension.fromValue(statusCode).message;
        } 
        break;
      case DioExceptionType.cancel:
        break;
      case DioExceptionType.unknown:
        return "No Internet Connection";
      case DioExceptionType.badCertificate:
        return "Internal Server Error";
      case DioExceptionType.connectionError:
        return "Connection Error";
      default:
        return "Something went wrong";
    }
    return "Something went wrong";
  }
  
}
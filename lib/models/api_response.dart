import 'package:devlog/models/failure_model.dart';

class ApiResponse {
  final dynamic data;
  final FailureModel? error;

  ApiResponse({this.data, this.error});
}
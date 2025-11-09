enum ApiCallsDbType { update, comment, duedate }

class ApiCallDbHelper {
  static const Map<ApiCallsDbType, String> apiCallsMap = {
    ApiCallsDbType.update: 'update',
    ApiCallsDbType.comment: 'comment',
    ApiCallsDbType.duedate: 'duedate',
  };

  static String getApiCall(ApiCallsDbType type) {
    return apiCallsMap[type] ?? 'update';
  }
}

enum ApiType{
  get,
  post,
  put
}

extension ApiTypeExtension on ApiType {
  String get method {
    switch (this) {
      case ApiType.get:
        return 'GET';
      case ApiType.post:
        return 'POST';
      case ApiType.put:
        return 'PUT';
      default:
        return 'GET';
    }
  }
}
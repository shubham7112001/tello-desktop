enum StatusCode {
  badRequest,
  unauthorized,
  forbidden,
  notFound,
  conflict,
  internalServerError,
  unknown
}

extension StatusCodeExtension on StatusCode {
  int get value {
    switch (this) {
      case StatusCode.badRequest:
        return 400;
      case StatusCode.unauthorized:
        return 401;
      case StatusCode.forbidden:
        return 403;
      case StatusCode.notFound:
        return 404;
      case StatusCode.conflict:
        return 409;
      case StatusCode.internalServerError:
        return 500;
      case StatusCode.unknown:
        return -1; // A special value for unknown status
    }
  }

  static StatusCode fromValue(int value) {
    switch (value) {
      case 400:
        return StatusCode.badRequest;
      case 401:
        return StatusCode.unauthorized;
      case 403:
        return StatusCode.forbidden;
      case 404:
        return StatusCode.notFound;
      case 409:
        return StatusCode.conflict;
      case 500:
        return StatusCode.internalServerError;
      default:
        return StatusCode.unknown; // Default value for unknown status
    }
  }

  String get message {
    switch (this) {
      case StatusCode.badRequest:
        return "Bad Request";
      case StatusCode.unauthorized:
        return "User Unauthorized";
      case StatusCode.forbidden:
        return "Forbidden";
      case StatusCode.notFound:
        return "Not Found";
      case StatusCode.conflict:
        return "Conflict";
      case StatusCode.internalServerError:
        return "Internal Server Error";
      case StatusCode.unknown:
        return "Something went wrong"; // Default message
    }
  }
}

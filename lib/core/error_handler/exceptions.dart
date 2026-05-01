class AppException implements Exception {
  final String message;
  final String? code;
  final int? statusCode;

  AppException(this.message, {this.code, this.statusCode});

  @override
  String toString() => 'AppException: $message'
      '${code != null ? ' (Code: $code)' : ''}'
      '${statusCode != null ? ' (Status: $statusCode)' : ''}';
   
}

class AuthException extends AppException {
  AuthException(super.message, {super.code, super.statusCode});
}
class NetworkException extends AppException {
  NetworkException(super.message, {super.statusCode});
}

class ServerException extends AppException {
  ServerException(super.message, {super.statusCode});
}

class ParseException extends AppException {
  ParseException(super.message, {super.code});
}

class ClientException extends AppException {
  ClientException(super.message, {super.statusCode});
}

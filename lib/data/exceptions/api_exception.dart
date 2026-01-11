class ApiException implements Exception {
  final int? statusCode;
  final String message;
  final dynamic data;

  ApiException({required this.statusCode, required this.message, this.data});

  @override
  String toString() =>
      'ApiException(statusCode: $statusCode, message: $message)';
}

class BadRequestException extends ApiException {
  BadRequestException({String? message, super.data})
    : super(statusCode: 400, message: message ?? 'リクエストが不正です');
}

class UnauthorizedException extends ApiException {
  UnauthorizedException({String? message, super.data})
    : super(statusCode: 401, message: message ?? '認証されていません');
}

class ForbiddenException extends ApiException {
  ForbiddenException({String? message, super.data})
    : super(statusCode: 403, message: message ?? 'アクセスが拒否されました');
}

class NotFoundException extends ApiException {
  NotFoundException({String? message, super.data})
    : super(statusCode: 404, message: message ?? 'リソースが見つかりません');
}

class InternalServerException extends ApiException {
  InternalServerException({String? message, super.data})
    : super(statusCode: 500, message: message ?? 'サーバーエラーが発生しました');
}

class NetworkException extends ApiException {
  NetworkException({String? message})
    : super(statusCode: null, message: message ?? 'ネットワークエラーが発生しました');
}

/// 診断関連のカスタム例外クラス
class DiagnosisException implements Exception {
  final String message;
  final dynamic originalError;

  DiagnosisException(this.message, [this.originalError]);

  @override
  String toString() => 'DiagnosisException: $message';
}

/// API通信関連の例外
class DiagnosisApiException extends DiagnosisException {
  final int? statusCode;

  DiagnosisApiException(super.message, [super.originalError, this.statusCode]);

  @override
  String toString() => 'DiagnosisApiException: $message (status: $statusCode)';
}

/// 診断データ解析関連の例外
class DiagnosisDataException extends DiagnosisException {
  final String dataType;

  DiagnosisDataException(super.message, this.dataType, [super.originalError]);

  @override
  String toString() => 'DiagnosisDataException: $message (dataType: $dataType)';
}

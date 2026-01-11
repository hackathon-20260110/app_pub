/// メソッドチェーンで検証ルールを組み立てるバリデーションユーティリティ
class ValidationUtil {
  final List<String? Function(dynamic)> _validators = [];

  /// nullチェック
  ValidationUtil notNull({String? message}) {
    _validators.add((value) {
      if (value == null) {
        return message ?? '値を入力してください';
      }
      return null;
    });
    return this;
  }

  /// 空文字チェック (String用)
  ValidationUtil notEmpty({String? message}) {
    _validators.add((value) {
      if (value is String && value.isEmpty) {
        return message ?? '値を入力してください';
      }
      return null;
    });
    return this;
  }

  /// 最小文字数チェック (String用)
  ValidationUtil minLength(int length, {String? message}) {
    _validators.add((value) {
      if (value is String && value.length < length) {
        return message ?? '$length文字以上で入力してください';
      }
      return null;
    });
    return this;
  }

  /// 最大文字数チェック (String用)
  ValidationUtil maxLength(int length, {String? message}) {
    _validators.add((value) {
      if (value is String && value.length > length) {
        return message ?? '$length文字以内で入力してください';
      }
      return null;
    });
    return this;
  }

  /// 正規表現パターンチェック (String用)
  ValidationUtil pattern(RegExp regex, {String? message}) {
    _validators.add((value) {
      if (value is String && !regex.hasMatch(value)) {
        return message ?? '入力形式が正しくありません';
      }
      return null;
    });
    return this;
  }

  /// メールアドレス形式チェック
  ValidationUtil email({String? message}) {
    final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    _validators.add((value) {
      if (value is String && value.isNotEmpty && !emailRegex.hasMatch(value)) {
        return message ?? 'メールアドレスの形式が正しくありません';
      }
      return null;
    });
    return this;
  }

  /// 最小値チェック
  ValidationUtil min(num minValue, {String? message}) {
    _validators.add((value) {
      if (value is num && value < minValue) {
        return message ?? '$minValue以上の値を入力してください';
      }
      return null;
    });
    return this;
  }

  /// 最大値チェック
  ValidationUtil max(num maxValue, {String? message}) {
    _validators.add((value) {
      if (value is num && value > maxValue) {
        return message ?? '$maxValue以下の値を入力してください';
      }
      return null;
    });
    return this;
  }

  /// 全てのバリデーションを実行
  /// 最初に見つかったエラーメッセージを返す。全て通過した場合はnullを返す
  String? validate(dynamic value) {
    for (final validator in _validators) {
      final error = validator(value);
      if (error != null) {
        return error;
      }
    }
    return null;
  }
}

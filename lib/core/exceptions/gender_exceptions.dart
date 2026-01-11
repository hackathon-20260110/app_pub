class InvalidGenderValueException implements Exception {
  final String value;
  final String message;

  const InvalidGenderValueException(this.value, this.message);

  @override
  String toString() => 'InvalidGenderValueException: $message (value: $value)';
}

class GenderParseException implements Exception {
  final String input;
  final String message;

  const GenderParseException(this.input, this.message);

  @override
  String toString() => 'GenderParseException: $message (input: $input)';
}

class UnsupportedGenderException implements Exception {
  final String genderType;
  final String message;

  const UnsupportedGenderException(this.genderType, this.message);

  @override
  String toString() =>
      'UnsupportedGenderException: $message (type: $genderType)';
}

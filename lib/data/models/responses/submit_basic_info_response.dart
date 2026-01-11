class SubmitBasicInfoResponse {
  final String message;

  const SubmitBasicInfoResponse({required this.message});

  factory SubmitBasicInfoResponse.fromJson(Map<String, dynamic> json) {
    return SubmitBasicInfoResponse(message: json['message'] as String);
  }

  Map<String, dynamic> toJson() {
    return {'message': message};
  }

  SubmitBasicInfoResponse copyWith({String? message}) {
    return SubmitBasicInfoResponse(message: message ?? this.message);
  }
}

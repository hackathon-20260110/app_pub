class DebugEchoResponse {
  final String message;
  DebugEchoResponse({required this.message});

  factory DebugEchoResponse.fromJson(Map<String, dynamic> json) {
    return DebugEchoResponse(message: json['message']);
  }
}

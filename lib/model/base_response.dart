class BaseResponse {
  final String message;

  factory BaseResponse.fromJson(Map<String, dynamic> json) {
    return BaseResponse(message: json['message']);
  }

  BaseResponse({required this.message});
}

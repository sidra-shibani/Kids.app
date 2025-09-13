class PinCodeModelResponse {
  final String pinCode;
  final String? message;
  final int? code;
  final dynamic data;

  PinCodeModelResponse({
    required this.pinCode,
    this.message,
    this.code,
    this.data,
  });

  Map<String, dynamic> toJson() {
    return {
      'pin_code': pinCode,

      'message': message,
      'code': code,
      'data': data,
    };
  }

  factory PinCodeModelResponse.fromJson(Map<String, dynamic> json) {
    return PinCodeModelResponse(
      pinCode: json['pin_code'] ?? '',
      message: json['message'],
      code: json['code'],
      data: json['data'],
    );
  }

  @override
  String toString() {
    return 'PinCodeModelResponse(pinCode: $pinCode, message: $message, code: $code, data: $data)';
  }
}

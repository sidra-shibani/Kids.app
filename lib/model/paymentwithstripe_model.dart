class PaymentResponse {
  final PaymentData data;
  final String message;
  final int code;

  PaymentResponse({
    required this.data,
    required this.message,
    required this.code,
  });

  factory PaymentResponse.fromJson(Map<String, dynamic> json) {
    return PaymentResponse(
      data: PaymentData.fromJson(json['data']),
      message: json['message'],
      code: json['code'],
    );
  }

  Map<String, dynamic> toJson() => {
    'data': data.toJson(),
    'message': message,
    'code': code,
  };
}

class PaymentData {
  final String checkoutUrl;

  PaymentData({required this.checkoutUrl});

  factory PaymentData.fromJson(Map<String, dynamic> json) {
    return PaymentData(checkoutUrl: json['checkout_url']);
  }

  Map<String, dynamic> toJson() => {'checkout_url': checkoutUrl};
}

class PaymentRequest {
  final String promoCode;
  final String paymentMethod;
  final int courseId;

  PaymentRequest({
    required this.promoCode,
    required this.paymentMethod,
    required this.courseId,
  });

  Map<String, dynamic> toJson() => {
    'promo_code': promoCode,
    'payment_method': paymentMethod,
    'course_id': courseId,
  };
}

class StripeCheckoutResponse {
  final StripeCheckoutData data;
  final String message;
  final int code;

  StripeCheckoutResponse({
    required this.data,
    required this.message,
    required this.code,
  });

  factory StripeCheckoutResponse.fromJson(Map<String, dynamic> json) {
    return StripeCheckoutResponse(
      data: StripeCheckoutData.fromJson(json['data']),
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'data': data.toJson(), 'message': message, 'code': code};
  }
}

class StripeCheckoutData {
  final String checkoutUrl;

  StripeCheckoutData({required this.checkoutUrl});

  factory StripeCheckoutData.fromJson(Map<String, dynamic> json) {
    return StripeCheckoutData(checkoutUrl: json['checkout_url'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'checkout_url': checkoutUrl};
  }
}

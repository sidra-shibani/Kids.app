class PaymentProcessModelResponse {
  final String promoCode;
  final String paymentMethod;
  final int courseId;

  PaymentProcessModelResponse({
    required this.promoCode,
    required this.paymentMethod,
    required this.courseId,
  });

  Map<String, dynamic> toJson() {
    return {
      'promo_code': promoCode,
      'payment_method': paymentMethod,
      'course_id': courseId,
    };
  }

  factory PaymentProcessModelResponse.fromJson(Map<String, dynamic> json) {
    return PaymentProcessModelResponse(
      promoCode: json['promo_code'] ?? '',
      paymentMethod: json['payment_method'] ?? '',
      courseId: json['course_id'] ?? 0,
    );
  }

  @override
  String toString() {
    return 'PaymentProcessModelResponse(promoCode: $promoCode, paymentMethod: $paymentMethod, courseId: $courseId, )';
  }
}

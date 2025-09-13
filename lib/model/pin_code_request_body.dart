class PinCodeRequestBody {
  final String pinCode;
  PinCodeRequestBody({required this.pinCode});

  Map<String, dynamic> toJson() {
    return {'pin_code': pinCode};
  }

  @override
  String toString() {
    return 'PinCodeModelResponse(pinCode: $pinCode)';
  }
}

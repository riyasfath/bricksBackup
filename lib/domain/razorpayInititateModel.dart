class RazorpayInitiateResponse {
  final String razorpayOrderId;
  final double amount;
  final String razorpayKey;
  final String customerOrderNumber;
  final String razorpayPaymentId;

  RazorpayInitiateResponse({
    required this.razorpayOrderId,
    required this.amount,
    required this.razorpayKey,
    required this.customerOrderNumber,
    required this.razorpayPaymentId,
  });

  factory RazorpayInitiateResponse.fromJson(Map<String, dynamic> json) {
    return RazorpayInitiateResponse(
      razorpayOrderId: json['payment']['razorpay_order_id'] ?? "",
      amount: json['payment']['amount'] ?? 0.0,
      razorpayKey: json['razorpay_key'] ?? "",
      customerOrderNumber: json['customer_order_number'] ?? "",
      razorpayPaymentId: json['payment']['razorpay_payment_id'] ?? "",
    );
  }
}

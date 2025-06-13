import 'package:bricksnmix/Controller/PaymentController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentPage extends StatefulWidget {
  final String price;
  final String quantity;
  final String deliveryCharge;
  final String totalPrice;
  const PaymentPage({
    super.key,
    required this.price,
    required this.quantity,
    required this.deliveryCharge,
    required this.totalPrice,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  @override
  Widget build(BuildContext context) {
    final PaymentController paymentController = Get.put(PaymentController());
    paymentController.makeisPaymentExpandedFalse();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Payments',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          children: [
            Obx(
              () {
                return GestureDetector(
                  onTap: () {
                    paymentController.changePaymentExpanded();
                  },
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Appcolors.forestGreenLighterDisableColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 5),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text(
                                "Total Amount",
                                style: TextStyle(
                                  color: Appcolors.forestGreen,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Image.asset(
                                paymentController.isPaymentExpanded.value
                                    ? Assets.upArrow
                                    : Assets.downArrow,
                                color: Appcolors.forestGreen,
                              ),
                              const Spacer(),
                              Text(
                                "₹ ${widget.totalPrice}",
                                style: const TextStyle(
                                  color: Appcolors.forestGreen,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 5),
                        if (paymentController.isPaymentExpanded.value)
                          SizedBox(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              child: Column(
                                children: [
                                  rowWidgets("Price", "₹ ${widget.price}"),
                                  const SizedBox(height: 4),
                                  rowWidgets("Quantity", widget.quantity),
                                  const SizedBox(height: 4),
                                  rowWidgets(
                                      "Delivery Charge",
                                      widget.deliveryCharge == "0.0"
                                          ? "Free"
                                          : widget.deliveryCharge),
                                  const SizedBox(height: 15),
                                ],
                              ),
                            ),
                          )
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

Widget rowWidgets(key, value) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        key,
        style: const TextStyle(
          color: Appcolors.forestGreen,
          fontWeight: FontWeight.w500,
          fontSize: 15,
        ),
      ),
      Text(
        value,
        style: const TextStyle(
          color: Appcolors.forestGreen,
          fontWeight: FontWeight.w500,
          fontSize: 15,
        ),
      )
    ],
  );
}

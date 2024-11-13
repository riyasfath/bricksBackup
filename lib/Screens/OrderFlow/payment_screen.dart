import 'package:bricksnmix/Controller/PaymentController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentScreen extends StatelessWidget {
  final double totalPrice;
  const PaymentScreen({super.key, required this.totalPrice});

  @override
  Widget build(BuildContext context) {
    final PaymentController paymentController = Get.put(PaymentController());
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Payment',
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
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            const Center(
              child: Text(
                "Select the Payment Method",
                style: TextStyle(
                  color: Appcolors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: height * 0.02,
            ),
            Container(
              height: height * 0.09,
              width: width * width,
              decoration: BoxDecoration(
                color: Appcolors.forestGreen,
                border: Border.all(color: Appcolors.grey),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total Amount",
                      style: TextStyle(
                        color: Appcolors.pureWhite,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      totalPrice.toString(),
                      style: const TextStyle(
                        color: Appcolors.pureWhite,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: height * 0.02,
            ),
            Container(
              // height: height * 0.4,
              width: width * width,
              decoration: BoxDecoration(
                border: Border.all(color: Appcolors.grey),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Obx(
                  () {
                    return ListView(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: RadioListTile(
                                activeColor: Appcolors.forestGreen,
                                title: const Text('UPI Apps'),
                                value: 1,
                                groupValue:
                                    paymentController.selectedValue.value,
                                onChanged: (value) {
                                  paymentController.updateRadioButton(value);
                                },
                              ),
                            ),
                            Image.asset(
                              Assets.upiImg,
                              width: width * 0.2,
                              height: height * 0.05,
                            ),
                          ],
                        ),
                        // if (paymentController.selectedValue.value == 1 &&
                        //     paymentController.errorMessage.isNotEmpty)
                        //   Padding(
                        //     padding: const EdgeInsets.only(left: 16.0),
                        //     child: Text(
                        //       paymentController.errorMessage.value,
                        //       style: const TextStyle(color: Appcolors.red),
                        //     ),
                        //   ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: RadioListTile(
                                activeColor: Appcolors.forestGreen,
                                title: const Text('Cash on Delivery'),
                                value: 2,
                                groupValue:
                                    paymentController.selectedValue.value,
                                onChanged: (value) {
                                  paymentController.updateRadioButton(value);
                                },
                              ),
                            ),
                            Image.asset(
                              Assets.codImg,
                              width: width * 0.2,
                              height: height * 0.05,
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: RadioListTile(
                                activeColor: Appcolors.forestGreen,
                                title: const Text('Credit or Debit Card'),
                                value: 3,
                                groupValue:
                                    paymentController.selectedValue.value,
                                onChanged: (value) {
                                  paymentController.updateRadioButton(value);
                                },
                              ),
                            ),
                            Image.asset(
                              Assets.creditOrDebitImg,
                              width: width * 0.2,
                              height: height * 0.05,
                            ),
                          ],
                        ),
                        // if (paymentController.selectedValue.value == 3 &&
                        //     paymentController.errorMessage.isNotEmpty)
                        //   Padding(
                        //     padding: const EdgeInsets.only(left: 16.0),
                        //     child: Text(
                        //       paymentController.errorMessage.value,
                        //       style: const TextStyle(color: Appcolors.red),
                        //     ),
                        //   ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: RadioListTile(
                                activeColor: Appcolors.forestGreen,
                                title: const Text('Net Banking'),
                                value: 4,
                                groupValue:
                                    paymentController.selectedValue.value,
                                onChanged: (value) {
                                  paymentController.updateRadioButton(value);
                                },
                              ),
                            ),
                            Image.asset(
                              Assets.netBankingImg,
                              width: width * 0.2,
                              height: height * 0.05,
                            ),
                          ],
                        ),
                        // if (paymentController.selectedValue.value == 4 &&
                        //     paymentController.errorMessage.isNotEmpty)
                        //   Padding(
                        //     padding: const EdgeInsets.only(left: 16.0),
                        //     child: Text(
                        //       paymentController.errorMessage.value,
                        //       style: const TextStyle(color: Appcolors.red),
                        //     ),
                        //   ),
                      ],
                    );
                  },
                ),
              ),
            ),
            Obx(() {
              return paymentController.errorMessage.value.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.only(top: 10.0),
                      child: Text(
                        paymentController.errorMessage.value,
                        style: const TextStyle(
                          color: Appcolors.red,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  : const SizedBox.shrink();
            }),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Obx(
          () {
            return ElevatedButton(
              // onPressed: paymentController.selectedValue.value == null
              //     ? null
              //     : () {
              //         if (paymentController.selectedValue.value != 2) {
              //           paymentController.setErrorMessage(
              //               'This feature is currently unavailable');
              //         } else {
              //           paymentController.setErrorMessage('');
              //           paymentController.placeOrder();
              //         }
              //       },
              onPressed: () {
                if (paymentController.selectedValue.value == null) {
                  paymentController
                      .setErrorMessage('Please select a payment method');
                } else if (paymentController.selectedValue.value != 2) {
                  paymentController
                      .setErrorMessage('This feature is currently unavailable');
                } else {
                  paymentController.setErrorMessage('');
                  paymentController.placeOrder();
                }
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: paymentController.selectedValue.value == null
                    ? Appcolors.grey // Disable color when no selection
                    : Appcolors.forestGreen,
                foregroundColor: Appcolors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: paymentController.isLoading.isTrue
                  ? const CircularProgressIndicator()
                  : const Text(
                      'Place Order',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Appcolors.pureWhite,
                      ),
                    ),
            );
          },
        ),
      ),
    );
  }
}

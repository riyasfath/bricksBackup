import 'package:bricksnmix/Controller/PaymentController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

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
                border: Border.all(color: Appcolors.grey),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Padding(
                padding: EdgeInsets.all(12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total Amount",
                      style: TextStyle(
                        color: Appcolors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "\$ 5.00",
                      style: TextStyle(
                        color: Appcolors.black,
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
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Appcolors.forestGreen,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: const Text(
            'Place Order',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Appcolors.pureWhite,
            ),
          ),
        ),
      ),
    );
  }
}

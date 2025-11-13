import 'package:bricksnmix/Controller/OrderSummaryController.dart';
import 'package:bricksnmix/Controller/PaymentController.dart';
import 'package:bricksnmix/Custom_Widget/showEmptyAlert.dart';
import 'package:bricksnmix/Screens/OrderFlow/payment_page.dart';
import 'package:bricksnmix/Screens/address/add_address.dart';
import 'package:bricksnmix/Screens/address/select_address.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderSummary extends StatefulWidget {
  const OrderSummary({super.key});

  @override
  State<OrderSummary> createState() => _OrderSummaryState();
}

class _OrderSummaryState extends State<OrderSummary> {
  final OrderSummaryController orderSummaryController =
      Get.put(OrderSummaryController());
  final PaymentController paymentController = Get.put(PaymentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Order Summary',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        if (orderSummaryController.getSelectedAddressLoading.isTrue ||
            orderSummaryController.getOrderSummaryLoading.isTrue) {
          return const Center(child: CircularProgressIndicator());
        }

        return Padding(
          padding: const EdgeInsets.all(12.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- DELIVERY ADDRESS SECTION ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Delivery To:",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Appcolors.black,
                      ),
                    ),
                    InkWell(
                      onTap: () => Get.to(() => const SelectAddress()),
                      child: Container(
                        height: 30,
                        width: 100,
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(5.0)),
                          border: Border.all(color: Appcolors.grey),
                        ),
                        child: const Center(
                          child: Text(
                            "Change",
                            style: TextStyle(
                              color: Appcolors.forestGreen,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 10),

                // --- ADDRESS BOX ---
                GetBuilder<OrderSummaryController>(
                  builder: (controller) {
                    if (controller.getSelectedAddressLoading.isTrue) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (controller.addressList.isEmpty) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        Get.to(() => const AddAddress());
                      });
                      return const SizedBox.shrink();
                    } else {
                      var address = controller.addressList[0];
                      return Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          border: Border.all(color: Appcolors.black26),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(address.name,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 10),
                              Text(
                                  "${address.houseName}, ${address.city}, ${address.landmark}"),
                              Text("${address.state} - ${address.pincode}"),
                              const SizedBox(height: 10),
                              Text(address.mobile),
                            ],
                          ),
                        ),
                      );
                    }
                  },
                ),

                const SizedBox(height: 20),

                // --- PRICE DETAILS SECTION ---
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Appcolors.black26),
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Price Details",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 10),
                      Divider(color: Appcolors.containercolor),
                      const SizedBox(height: 10),
                      _buildPriceRow("Sub Total",
                          "₹ ${orderSummaryController.totalPrice.value.toStringAsFixed(2)}"),
                      _buildPriceRow("CGST",
                          "₹ ${orderSummaryController.totalcgst.value.toStringAsFixed(2)}"),
                      _buildPriceRow("SGST",
                          "₹ ${orderSummaryController.totalsgst.value.toStringAsFixed(2)}"),
                      _buildPriceRow("Total TAX",
                          "₹ ${orderSummaryController.totalTax.value.toStringAsFixed(2)}"),
                      _buildPriceRow(
                        "Delivery Charge",
                        orderSummaryController.deliveryCharge.value == 0.0
                            ? "Free"
                            : "₹ ${orderSummaryController.deliveryCharge.value.toStringAsFixed(2)}",
                      ),
                      const Divider(
                          height: 25, color: Appcolors.containercolor),
                      _buildPriceRow(
                        "Grand Total",
                        "₹ ${orderSummaryController.totalPrice.value.toStringAsFixed(2)}",
                        isBold: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // --- CONTINUE BUTTON ---
                GestureDetector(
                  onTap: () {
                    if (orderSummaryController.addressList.isEmpty) {
                      showErrorDialog(
                          context, "Please add an address before continuing");
                    } else {
                      Get.to(() => PaymentPage(
                            price: orderSummaryController.offerPrice.value
                                .toStringAsFixed(2),
                            quantity: orderSummaryController.quantity.value
                                .toString(),
                            deliveryCharge: orderSummaryController
                                .deliveryCharge.value
                                .toStringAsFixed(2),
                            totalPrice: orderSummaryController.totalPrice.value
                                .toStringAsFixed(2),
                          ));
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    height: 55,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Appcolors.forestGreen,
                    ),
                    child: const Center(
                      child: Text(
                        "Continue to Payment",
                        style: TextStyle(
                          color: Appcolors.pureWhite,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40), // spacing at bottom
              ],
            ),
          ),
        );
      }),
    );
  }

  /// Helper for price summary rows
  Widget _buildPriceRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Appcolors.textcolor3,
              fontSize: 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: Appcolors.black,
              fontSize: 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

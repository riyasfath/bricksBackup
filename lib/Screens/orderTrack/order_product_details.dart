import 'package:bricksnmix/Controller/OrderController.dart';
import 'package:bricksnmix/domain/orderModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderProductDetailsPage extends StatelessWidget {
  final OrdersModel order;
  final bool isCancelRequired;
  const OrderProductDetailsPage({
    super.key,
    required this.order,
    required this.isCancelRequired,
  });

  @override
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    return Padding(
      padding: EdgeInsets.all(width * 0.04),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOrderInfo(
              width,
              order,
              isCancelRequired,
            ),
            SizedBox(height: width * 0.05),
            _buildPriceDetails(width, order),
            SizedBox(height: width * 0.02),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderInfo(
    double width,
    OrdersModel order,
    isCancelRequired,
  ) {
    String SERVER_URL = ApiConfig.baseUrl;
    final OrderController orderController = Get.put(OrderController());
    return Container(
      padding: EdgeInsets.all(width * 0.03),
      decoration: BoxDecoration(
        border: Border.all(color: Appcolors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                text: TextSpan(
                  text: 'Order ID: '.tr,
                  style: const TextStyle(
                    color: Appcolors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                  children: [
                    TextSpan(
                      text: order.orderNumber,
                      style: const TextStyle(
                        color: Appcolors.textGrey,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    )
                  ],
                ),
              ),
              Text(
                "Sub Total: ₹ ${order.price}".tr,
                style: const TextStyle(
                  color: Appcolors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const Divider(color: Appcolors.grey),
          SizedBox(height: width * 0.02),
          Row(
            children: [
              Container(
                width: width * 0.2,
                height: width * 0.2,
                decoration: BoxDecoration(
                  color: Appcolors.grey,
                  borderRadius: BorderRadius.circular(16),
                ),
                child:
                    Uri.tryParse(order.productImages[0].imageUrl)?.isAbsolute ==
                            false
                        ? Image.network(
                            '$SERVER_URL${order.productImages[0].imageUrl}',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Image.asset(Assets.noImageAvailable),
                          )
                        : Image.asset(
                            Assets.noImageAvailable,
                          ),
              ),
              SizedBox(width: width * 0.03),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.name.length > 22
                        ? '${order.name.substring(0, 22)}...'
                        : order.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: width * 0.04,
                    ),
                  ),
                  Text(
                    "Quantity - ${order.quantity}".tr,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Appcolors.textGrey,
                    ),
                  ),
                  Text(
                    "₹ ${order.price}",
                    style: const TextStyle(
                      color: Appcolors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Divider(color: Appcolors.grey),
          Row(
            children: [
              Text(
                "Expected Delivery: ".tr,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                order.deliveryDate,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Appcolors.textGrey,
                ),
              ),
            ],
          ),
          const Divider(color: Appcolors.grey),
          SizedBox(height: width * 0.02),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.location_on,
                color: Appcolors.black,
                size: width * 0.06, // Responsive icon size
              ),
              SizedBox(width: width * 0.03),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.address[0].name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Appcolors.textGrey,
                    ),
                  ),
                  Text(
                    order.address[0].houseName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Appcolors.textGrey,
                    ),
                  ),
                  Text(
                    '${order.address[0].city}, ${order.address[0].state}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Appcolors.textGrey,
                    ),
                  ),
                  Text(
                    order.address[0].pincode.toString(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Appcolors.textGrey,
                    ),
                  ),
                  Text(
                    order.address[0].mobileNumber,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Appcolors.textGrey,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Divider(color: Appcolors.grey),
          Text(
            "Mode of Payment: ${order.paymentMethod}".tr,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const Divider(color: Appcolors.grey),

          // --- cancel button

          Row(
            children: [
              SizedBox(width: width * 0.04),
              Expanded(
                child: isCancelRequired
                    ? ElevatedButton(
                        onPressed: () async {
                          bool? result = await Get.dialog(
                            Dialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Container(
                                width: 300,
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Cancel Order Confirmation'.tr,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w900,
                                        fontSize: 15,
                                        color: Appcolors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    const Text(
                                        'Are you certain you want to cancel this item?'),
                                    const SizedBox(height: 20),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        TextButton(
                                          onPressed: () {
                                            Get.back();
                                          },
                                          child: Text(
                                            'Cancel'.tr,
                                            style: TextStyle(
                                              color: Appcolors.black,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            orderController.cancelOrder(
                                              order.orderNumber,
                                              order.id,
                                            );
                                            Get.back(result: false);
                                          },
                                          child: Text(
                                            'Continue'.tr,
                                            style: TextStyle(
                                              color: Appcolors.forestGreen,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );

                          // Handle the result based on the user's choice
                          if (result == true) {
                            Get.back();
                          } else if (result == false) {
                            orderController.getPendingOrders();
                            Get.back(result: false);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Appcolors.forestGreen,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          'Cancel'.tr,
                          style: TextStyle(
                            color: Appcolors.pureWhite,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    : const SizedBox(),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildPriceDetails(double width, OrdersModel order) {
    return Container(
      padding: EdgeInsets.all(width * 0.03),
      decoration: BoxDecoration(
        border: Border.all(color: Appcolors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Price Details".tr,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const Divider(color: Appcolors.grey),
          _buildPriceDetailRow(
              "Original Price".tr, "₹ ${order.actualPrice.toString()}", width),
          _buildPriceDetailRow(
              "Offer Price".tr, "₹ ${order.price.toString()}", width),
          _buildPriceDetailRow("Quantity".tr, order.quantity.toString(), width),
          _buildPriceDetailRow(
            "Delivery Charge".tr,
            order.deliveryCharge == 0.0
                ? 'Free'.tr
                : "₹ ${order.deliveryCharge.toString()}",
            width,
          ),
          const Divider(color: Appcolors.grey),
          _buildPriceDetailRow(
            "SUB TOTAL".tr,
            "₹ ${order.subTotal}",
            width,
            isBold: true,
          ),
        ],
      ),
    );
  }

  Widget _buildPriceDetailRow(String title, String value, double width,
      {bool isBold = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: width * 0.01),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: width * 0.04,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: width * 0.04,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:bricksnmix/Screens/orderTrack/order.dart';
import 'package:bricksnmix/Screens/orderTrack/order_product_details.dart';
import 'package:bricksnmix/domain/orderModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderDetailScreen extends StatefulWidget {
  final OrdersModel order;
  final bool isCancelRequired;
  final String orderStatus;
  const OrderDetailScreen({
    super.key,
    required this.order,
    required this.isCancelRequired,
    required this.orderStatus,
  });

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Order Details'.tr,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Column(
        children: [
          const Divider(
            color: Appcolors.grey,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    OrderTrack(
                      order: widget.order,
                      orderStatus: widget.orderStatus,
                    ),
                    OrderProductDetailsPage(
                      order: widget.order,
                      isCancelRequired: widget.isCancelRequired,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

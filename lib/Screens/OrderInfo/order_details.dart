import 'package:bricksnmix/Screens/OrderInfo/order_tracking_info.dart';
import 'package:bricksnmix/Screens/OrderInfo/ordered_product_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerOrderDetails extends StatefulWidget {
  const CustomerOrderDetails({super.key});

  @override
  State<CustomerOrderDetails> createState() => _CustomerOrderDetailsState();
}

class _CustomerOrderDetailsState extends State<CustomerOrderDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Order Details'.tr,
          style: TextStyle(fontWeight: FontWeight.normal, fontSize: 18),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          children: [
            OrderTrackingTimeline(
              isOrderPlaced: true,
              isOrderShipped: true,
              isOrderDelivered: false,
            ),
            OrderedProductDetails(),
          ],
        ),
      ),
    );
  }
}

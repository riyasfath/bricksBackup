import 'package:bricksnmix/Screens/OrderInfo/my_timeline_tile.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderTrackingTimeline extends StatefulWidget {
  final bool isOrderPlaced;
  final bool isOrderShipped;
  final bool isOrderDelivered;
  const OrderTrackingTimeline({
    super.key,
    required this.isOrderPlaced,
    required this.isOrderShipped,
    required this.isOrderDelivered,
  });

  @override
  State<OrderTrackingTimeline> createState() => _OrderTrackingTimelineState();
}

class _OrderTrackingTimelineState extends State<OrderTrackingTimeline> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
        children: [
          MyTimeLineTile(
            isFirst: true,
            isLast: false,
            isPast: widget.isOrderPlaced,
            eventCard: const Text(
              "Order Placed, October 12",
              style: TextStyle(
                color: Appcolors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          MyTimeLineTile(
            isFirst: false,
            isLast: false,
            isPast: widget.isOrderShipped,
            eventCard: Text(
              "Order Shipped".tr,
              style: TextStyle(
                color: Appcolors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          MyTimeLineTile(
            isFirst: false,
            isLast: true,
            isPast: widget.isOrderDelivered,
            eventCard: Text(
              "Order Delivered".tr,
              style: TextStyle(
                color: Appcolors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
        ],
      ),
    );
  }
}

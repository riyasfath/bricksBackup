import 'package:bricksnmix/Screens/order/cancelled.dart';
import 'package:bricksnmix/Screens/order/delivered.dart';
import 'package:bricksnmix/Screens/order/pending.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserOrders extends StatefulWidget {
  const UserOrders({super.key});

  @override
  State<UserOrders> createState() => _UserOrdersState();
}

class _UserOrdersState extends State<UserOrders> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Orders'.tr,
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          centerTitle: false,
          bottom: TabBar(
            labelColor: Appcolors.forestGreen,
            indicatorColor: Appcolors.forestGreen,
            tabs: [
              Tab(
                icon: Icon(Icons.pending),
                text: "Pending".tr,
              ),
              Tab(
                icon: Icon(Icons.delivery_dining_sharp),
                text: "Delivered".tr,
              ),
              Tab(
                icon: Icon(Icons.cancel_presentation_sharp),
                text: "Cancelled".tr,
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            // AllOrdersPage(),
            Pending(),
            Delivered(),
            CancelledOrder(),
          ],
        ),
      ),
    );
  }
}

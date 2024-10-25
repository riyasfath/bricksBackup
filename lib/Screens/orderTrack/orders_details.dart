import 'package:bricksnmix/Screens/orderTrack/order.dart';
import 'package:bricksnmix/Screens/orderTrack/order_product_details.dart';
import 'package:bricksnmix/domain/orderModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderDetailScreen extends StatefulWidget {
  final OrdersModel order;
  const OrderDetailScreen({super.key, required this.order});

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Order Details',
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
                    const OrderTrack(),
                    OrderProductDetailsPage(
                      order: widget.order,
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
// import 'package:bricksnmix/Screens/orderTrack/order.dart';
// import 'package:bricksnmix/Screens/orderTrack/order_product_details.dart';
// import 'package:bricksnmix/generated/appColors.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class OrderDetailScreen extends StatefulWidget {
//   final int orderId;

//   const OrderDetailScreen({super.key, required this.orderId});

//   @override
//   State<OrderDetailScreen> createState() => _OrderDetailScreenState();
// }

// class _OrderDetailScreenState extends State<OrderDetailScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'Order Details',
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         centerTitle: false,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () {
//             Get.back();
//           },
//         ),
//       ),
//       body: Column(
//         children: [
//           const Divider(
//             color: Appcolors.grey,
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     const OrderTrack(),
//                     OrderProductDetailsPage(orderId: widget.orderId),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

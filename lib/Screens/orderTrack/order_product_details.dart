import 'package:bricksnmix/domain/orderModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';

class OrderProductDetailsPage extends StatelessWidget {
  final OrdersModel order;
  const OrderProductDetailsPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;
    return Padding(
      padding: EdgeInsets.all(width * 0.04),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOrderInfo(width, order),
            SizedBox(height: width * 0.05),
            _buildPriceDetails(width, order),
            SizedBox(height: width * 0.02),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderInfo(double width, OrdersModel order) {
    String SERVER_URL = ApiConfig.baseUrl;
    return Container(
      padding: EdgeInsets.all(width * 0.03),
      decoration: BoxDecoration(
        border: Border.all(color: Appcolors.grey!),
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
                  text: 'Order ID: ',
                  style: const TextStyle(
                    color: Appcolors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                  children: [
                    TextSpan(
                      text: order.orderNumber,
                    )
                  ],
                ),
              ),
              Text(
                "Sub Total: \$ ${order.price}",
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
                  Text(order.name,
                      style: TextStyle(
                          fontSize: width * 0.04, fontWeight: FontWeight.bold)),
                  // Text(
                  //   "25 KG",
                  //   style: TextStyle(
                  //       fontWeight: FontWeight.bold, color: Appcolors.grey),
                  // ),
                  Text(
                    "Quantity - ${order.quantity}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Appcolors.grey,
                    ),
                  ),
                  Text(
                    "\$ ${order.price}",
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
              const Text(
                "Expected Delivery: ",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                order.deliveryDate,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Appcolors.grey,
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
                    'Adam Johns',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Appcolors.grey),
                  ),
                  Text(
                    'House Name',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Appcolors.grey),
                  ),
                  Text(
                    'Place, District, State',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Appcolors.grey),
                  ),
                  Text(
                    '682352',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Appcolors.grey),
                  ),
                  Text(
                    '9876543210',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Appcolors.grey),
                  ),
                ],
              ),
            ],
          ),
          Divider(color: Appcolors.grey),
          Text(
            "Mode of Payment: COD",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Divider(color: Appcolors.grey),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    side: BorderSide(
                      color: Appcolors.lightblue,
                      width: width * 0.005,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Icon(
                        Icons.headphones,
                        color: Appcolors.lightblue,
                      ),
                      Text(
                        'Contact Us',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Appcolors.lightblue,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: width * 0.04),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Appcolors.forestGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      color: Appcolors.pureWhite,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPriceDetails(double width, OrdersModel order) {
    return Container(
      padding: EdgeInsets.all(width * 0.03),
      decoration: BoxDecoration(
        border: Border.all(color: Appcolors.grey!),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Price Details",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const Divider(color: Appcolors.grey),
          _buildPriceDetailRow("Original Price", order.actualPrice.toString(), width),
          _buildPriceDetailRow("Offer Price", order.price.toString(), width),
          _buildPriceDetailRow("Quantity", order.quantity.toString(), width),
          _buildPriceDetailRow("Delivery Charge", order.deliveryCharge == 0.0 ? 'Free' : order.deliveryCharge.toString(), width),
          const Divider(color: Appcolors.grey),
          _buildPriceDetailRow("SUB TOTAL", "\$5.00", width, isBold: true),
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

// ====================== api ====================
// import 'package:bricksnmix/Controller/OrderController.dart';
// import 'package:bricksnmix/domain/orderModel.dart';
// import 'package:bricksnmix/generated/appColors.dart';
// import 'package:bricksnmix/generated/assets.dart';
// import 'package:bricksnmix/utils/config.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class OrderProductDetailsPage extends StatelessWidget {
//   final int orderId;

//   OrderProductDetailsPage({required this.orderId});

//   final OrderController orderController = Get.put(OrderController());

//   @override
//   Widget build(BuildContext context) {
//     String SERVER_URL = ApiConfig.baseUrl;
//     var screeenSize = MediaQuery.of(context).size;
//     var width = screeenSize.width;
//     var height = screeenSize.height;

//     orderController.getOrderById(orderId);

//     return Obx(() {
//       if (orderController.isOrderLoading.isTrue) {
//         return SizedBox(
//             height: 200, child: Center(child: CircularProgressIndicator()));
//       }

//       var order = orderController.selectedOrder.value;
//       if (order == null) {
//         return Center(child: Center(child: Text('Order not found.')));
//       }

//       return Padding(
//         padding: EdgeInsets.all(width * 0.04),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _buildOrderInfo(width, order),
//               SizedBox(height: width * 0.05),
//               _buildPriceDetails(width, order),
//               SizedBox(height: width * 0.02),
//             ],
//           ),
//         ),
//       );
//     });
//   }

//   Widget _buildOrderInfo(double width, OrdersModel order) {
//     return Container(
//       padding: EdgeInsets.all(width * 0.03),
//       decoration: BoxDecoration(
//         border: Border.all(color: Appcolors.grey!),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               RichText(
//                 text: TextSpan(
//                   text: 'Order ID: ',
//                   style: TextStyle(
//                       color: Appcolors.black, fontWeight: FontWeight.bold),
//                   children: [
//                     TextSpan(
//                       text: order.orderNumber,
//                     )
//                   ],
//                 ),
//               ),
//               Text(
//                 "Sub Total: \$${order.price}",
//                 style: TextStyle(
//                   color: Appcolors.black,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//           Divider(color: Appcolors.grey),
//           SizedBox(height: width * 0.02),
//           Row(
//             children: [
//               SizedBox(
//                 height: 100,
//                 width: 100,
//                 child: order.productImages[0].imageUrl != null &&
//                         Uri.tryParse(order.productImages[0].imageUrl!)
//                                 ?.isAbsolute ==
//                             false
//                     ? Image.network(
//                         order.productImages[0].imageUrl,
//                         //$SERVER_URL${order.productImages[0].imageUrl},
//                         height: 100,
//                         width: 100,
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) =>
//                             Image.asset(
//                           Assets.noImageAvailable,
//                           height: 100,
//                           width: 100,
//                           fit: BoxFit.cover,
//                         ),
//                       )
//                     : Image.asset(
//                         Assets.noImageAvailable,
//                         height: 100,
//                         width: 100,
//                         fit: BoxFit.cover,
//                       ),
//               ),
//               SizedBox(width: width * 0.03),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(order.name,
//                       style: TextStyle(
//                           fontSize: width * 0.04, fontWeight: FontWeight.bold)),
//                   Text(
//                     "${order.quantity} KG",
//                     style: const TextStyle(
//                         fontWeight: FontWeight.bold, color: Appcolors.grey),
//                   ),
//                   Text(
//                     "Quantity - ${order.quantity}",
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold, color: Appcolors.grey),
//                   ),
//                   Text("\$${order.price}",
//                       style: TextStyle(
//                           color: Appcolors.black, fontWeight: FontWeight.bold)),
//                 ],
//               ),
//             ],
//           ),
//           Divider(color: Appcolors.grey),
//           Row(
//             children: [
//               Text(
//                 "Expected Delivery: ",
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 order.deliveryDate,
//                 style: TextStyle(
//                     fontWeight: FontWeight.bold, color: Appcolors.grey),
//               ),
//             ],
//           ),
//           Divider(color: Appcolors.grey),
//           SizedBox(height: width * 0.02),
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Icon(
//                 Icons.location_on,
//                 color: Appcolors.black,
//                 size: width * 0.06, // Responsive icon size
//               ),
//               SizedBox(width: width * 0.03),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Sajidh",
//                     //order.deliveryAddress.name,
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold, color: Appcolors.grey),
//                   ),
//                   Text(
//                     "Sajidh Bhavan",
//                     // order.deliveryAddress.houseName,
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold, color: Appcolors.grey),
//                   ),
//                   Text(
//                     "Palakkad",
//                     // order.deliveryAddress.addressLine,
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold, color: Appcolors.grey),
//                   ),
//                   Text(
//                     "655689",
//                     //order.deliveryAddress.postalCode,
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold, color: Appcolors.grey),
//                   ),
//                   Text(
//                     "8845679034",
//                     // order.deliveryAddress.phoneNumber,
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold, color: Appcolors.grey),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           Divider(color: Appcolors.grey),
//           Text(
//             "Mode of Payment",
//             //"Mode of Payment: ${order.paymentMethod}",
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),
//           Divider(color: Appcolors.grey),
//           Row(
//             children: [
//               Expanded(
//                 child: OutlinedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(
//                     side: BorderSide(
//                       color: Appcolors.lightblue,
//                       width: width * 0.005,
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       Icon(
//                         Icons.headphones,
//                         color: Appcolors.lightblue,
//                       ),
//                       const Text(
//                         'Contact Us',
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: Appcolors.lightblue,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               SizedBox(width: width * 0.04),
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Appcolors.forestGreen,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: const Text(
//                     'Cancel',
//                     style: TextStyle(
//                         color: Appcolors.pureWhite,
//                         fontWeight: FontWeight.bold),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPriceDetails(double width, OrdersModel order) {
//     return Container(
//       padding: EdgeInsets.all(width * 0.03),
//       decoration: BoxDecoration(
//         border: Border.all(color: Appcolors.grey!),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "Price Details",
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),
//           Divider(color: Appcolors.grey),
//           _buildPriceDetailRow(
//               "Original Price", "\$${order.price}", width), // originalPrice
//           _buildPriceDetailRow(
//               "Offer Price", "\$${order.price}", width), //offerPrice
//           _buildPriceDetailRow("Quantity", "${order.quantity}", width),
//           // _buildPriceDetailRow(
//           //     "Delivery Charge",
//           //     order.deliveryCharge == 0 ? "Free" : "\$${order.deliveryCharge}",
//           //     width),
//           Divider(color: Appcolors.grey),
//           _buildPriceDetailRow("SUB TOTAL", "\$${order.price}", width,
//               isBold: true),
//         ],
//       ),
//     );
//   }

//   Widget _buildPriceDetailRow(String title, String value, double width,
//       {bool isBold = false}) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: width * 0.01),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             title,
//             style: TextStyle(
//               fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//               fontSize: width * 0.04,
//             ),
//           ),
//           Text(
//             value,
//             style: TextStyle(
//               fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//               fontSize: width * 0.04,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

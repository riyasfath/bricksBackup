import 'package:bricksnmix/Const/DottedLine_arrow.dart';
import 'package:bricksnmix/Controller/OrderController.dart';
import 'package:bricksnmix/Screens/orderTrack/orders_details.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/config.dart';

class Pending extends StatefulWidget {
  const Pending({super.key});

  @override
  State<Pending> createState() => _PendingState();
}

class _PendingState extends State<Pending> {
  final OrderController orderController = Get.put(OrderController());

  @override
  void initState() {
    super.initState();
    orderController.getPendingOrders();
  }

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return RefreshIndicator(
      onRefresh: () async {
        await orderController.getPendingOrders();
      },
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.02,
        ),
        child: Obx(() {
          if (orderController.isPendingLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (orderController.pendingOrderList.isEmpty) {
            return Center(child: Text("No Pending Orders".tr));
          }

          return ListView.separated(
            itemBuilder: (context, index) {
              var order = orderController.pendingOrderList[index];
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => OrderDetailScreen(
                        order: order,
                        isCancelRequired: true,
                        orderStatus: "pending".tr,
                      ),
                    ),
                  );
                },
                child: Container(
                  width: width,
                  decoration: BoxDecoration(
                    border: Border.all(color: Appcolors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(width * 0.03),
                    child: Column(
                      children: [
                        /// 🧾 Order Header (ID + Status)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Order ID".tr,
                                  style: TextStyle(
                                    color: Appcolors.grey,
                                    fontSize: width * 0.03,
                                  ),
                                ),
                                SizedBox(height: height * 0.005),
                                Text(
                                  order.orderNumber,
                                  style: TextStyle(
                                    color: Appcolors.black,
                                    fontSize: width * 0.04,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              height: height * 0.035,
                              width: width * 0.3,
                              decoration: BoxDecoration(
                                color: Appcolors.lightGreen,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Center(
                                child: Text(
                                  order.status,
                                  style: TextStyle(
                                    color: Appcolors.forestGreen,
                                    fontWeight: FontWeight.bold,
                                    fontSize: width * 0.03,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),

                        SizedBox(height: height * 0.01),

                        /// 🚚 Delivery Info
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildLocationTag(
                              width,
                              height,
                              Icons.local_shipping,
                              order.deliveryFrom,
                              9,
                            ),
                            const DottedLineWithArrow(width: 60),
                            _buildLocationTag(
                              width,
                              height,
                              Icons.location_on,
                              order.deliveryTo,
                              7,
                            ),
                          ],
                        ),

                        SizedBox(height: height * 0.01),

                        /// ⏰ Estimated Arrival
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.03,
                              vertical: height * 0.01,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Appcolors.grey),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Estimated arrival: '.tr,
                                  style: TextStyle(fontSize: width * 0.03),
                                ),
                                Text(
                                  order.deliveryDate,
                                  style: TextStyle(
                                    fontSize: width * 0.03,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(height: height * 0.02),

                        /// 🛍️ Product Info
                        Container(
                          width: width,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(width * 0.03),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                /// 🖼 Product Image
                                Container(
                                  width: width * 0.2,
                                  height: width * 0.2,
                                  decoration: BoxDecoration(
                                    color: Appcolors.grey.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  clipBehavior: Clip.hardEdge,
                                  child: (order.productImages.isNotEmpty &&
                                          order.productImages[0].imageUrl
                                              .isNotEmpty)
                                      ? Image.network(
                                          '$SERVER_URL${order.productImages[0].imageUrl}',
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  Image.asset(
                                                      Assets.noImageAvailable),
                                        )
                                      : Image.asset(Assets.noImageAvailable),
                                ),
                                SizedBox(width: width * 0.05),

                                /// 📄 Product Details (Name, Price, Qty)
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        order.name,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: width * 0.04,
                                        ),
                                      ),
                                      SizedBox(height: height * 0.008),
                                      Text(
                                        "₹ ${order.price}",
                                        style: TextStyle(
                                          fontSize: width * 0.04,
                                          color: Appcolors.black,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: height * 0.005),
                                      Text.rich(
                                        TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Quantity: '.tr,
                                              style: TextStyle(
                                                fontSize: width * 0.03,
                                                color: Colors.grey,
                                              ),
                                            ),
                                            TextSpan(
                                              text: '${order.quantity}',
                                              style: TextStyle(
                                                color: Appcolors.black,
                                                fontSize: width * 0.035,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) =>
                SizedBox(height: height * 0.02),
            itemCount: orderController.pendingOrderList.length,
          );
        }),
      ),
    );
  }

  /// 📍 Reusable location box
  Widget _buildLocationTag(
      double width, double height, IconData icon, String text, int limit) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.03,
        vertical: height * 0.01,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Appcolors.grey),
      ),
      child: Row(
        children: [
          Icon(icon, size: width * 0.04),
          SizedBox(width: width * 0.01),
          Text(
            text.length > limit ? '${text.substring(0, limit)}...' : text,
            style: TextStyle(
              fontSize: width * 0.03,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

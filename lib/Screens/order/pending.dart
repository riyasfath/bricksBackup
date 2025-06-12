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
            return const Center(child: Text("No Pending Orders"));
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
                        orderStatus: "pending",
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Order ID",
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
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
                                  Icon(Icons.local_shipping,
                                      size: width * 0.04),
                                  SizedBox(width: width * 0.01),
                                  Text(
                                    // order.deliveryFrom,
                                    order.deliveryFrom.length > 9
                                        ? '${order.deliveryFrom.substring(0, 9)}...'
                                        : order.deliveryFrom,
                                    style: TextStyle(
                                      fontSize: width * 0.03,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: width * 0.01),
                            const DottedLineWithArrow(width: 60),
                            SizedBox(width: width * 0.01),
                            Container(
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
                                  Icon(Icons.location_on, size: width * 0.04),
                                  SizedBox(width: width * 0.02),
                                  Text(
                                    order.deliveryTo.length > 7
                                        ? '${order.deliveryTo.substring(0, 7)}...'
                                        : order.deliveryTo,
                                    style: TextStyle(
                                      fontSize: width * 0.03,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: height * 0.01),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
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
                                  Text(
                                    'Estimated arrival: ',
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
                          ],
                        ),
                        SizedBox(height: height * 0.02),
                        Container(
                          width: width,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(width * 0.03),
                            child: Row(
                              children: [
                                Container(
                                  width: width * 0.2,
                                  height: width * 0.2,
                                  decoration: BoxDecoration(
                                    color: Appcolors.grey,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Uri.tryParse(order
                                                  .productImages[0].imageUrl)
                                              ?.isAbsolute ==
                                          false
                                      ? Image.network(
                                          '$SERVER_URL${order.productImages[0].imageUrl}',
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  Image.asset(
                                                      Assets.noImageAvailable),
                                        )
                                      : Image.asset(
                                          Assets.noImageAvailable,
                                        ),
                                ),
                                SizedBox(width: width * 0.05),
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
                                    SizedBox(height: height * 0.01),
                                    Text(
                                      order.price != null
                                          ? "₹ ${order.price}"
                                          : "₹ 0",
                                      style: TextStyle(
                                        fontSize: width * 0.04,
                                        color: Appcolors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: height * 0.01),
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: 'Quantity: ',
                                            style: TextStyle(
                                              fontSize: width * 0.03,
                                              color: Colors.grey,
                                            ),
                                          ),
                                          TextSpan(
                                            text: '${order.quantity}',
                                            style: TextStyle(
                                              color: Appcolors.black,
                                              fontSize: width * 0.04,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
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
}

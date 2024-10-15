import 'package:bricksnmix/Const/DottedLine_arrow.dart';
import 'package:bricksnmix/Controller/OrderController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../utils/config.dart';

class Pending extends StatefulWidget {
  @override
  State<Pending> createState() => _PendingState();
}

class _PendingState extends State<Pending> {
  final OrderController orderController = Get.put(OrderController());
  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    @override
    void initState() {
      super.initState();
      orderController.getPendingOrders();
    }

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.05,
        vertical: height * 0.02,
      ),
      child: Obx(() {
        if (orderController.isPendingLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (orderController.pendingOrderList.isEmpty) {
          return Center(child: Text("No Pending Orders"));
        }

        return ListView.separated(
          itemBuilder: (context, index) {
            var order = orderController.pendingOrderList[index];
            return Container(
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
                              Icon(Icons.local_shipping, size: width * 0.04),
                              SizedBox(width: width * 0.02),
                              Text(
                                order.deliveryFrom,
                                style: TextStyle(
                                  fontSize: width * 0.03,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: width * 0.01),
                        DottedLineWithArrow(width: 60),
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
                                order.deliveryTo,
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
                              child: order.productImages[0].imageUrl != null &&
                                      Uri.tryParse(order
                                                  .productImages[0].imageUrl!)
                                              ?.isAbsolute ==
                                          false
                                  ? Image.network(
                                      '$SERVER_URL${order.productImages[0].imageUrl}',
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error,
                                              stackTrace) =>
                                          Image.asset(Assets.noImageAvailable),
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
                                  order.name,
                                  style: TextStyle(
                                    fontSize: width * 0.04,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: height * 0.01),
                                Text(
                                  order.price != null
                                      ? "\$ ${order.price}"
                                      : "0",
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
            );
          },
          separatorBuilder: (context, index) => SizedBox(height: height * 0.02),
          itemCount: orderController.pendingOrderList.length,
        );
      }),
    );
  }
}

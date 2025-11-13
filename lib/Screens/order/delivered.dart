import 'package:bricksnmix/Const/DottedLine_arrow.dart';
import 'package:bricksnmix/Controller/OrderController.dart';
import 'package:bricksnmix/Screens/orderTrack/orders_details.dart';
import 'package:bricksnmix/Screens/reviews/Add_reviewsPage.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Delivered extends StatefulWidget {
  const Delivered({super.key});

  @override
  State<Delivered> createState() => _DeliveredState();
}

class _DeliveredState extends State<Delivered> {
  final OrderController orderController = Get.put(OrderController());

  @override
  void initState() {
    super.initState();
    orderController.getDeliveredOrders();
  }

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;

    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return RefreshIndicator(
      onRefresh: () async {
        await orderController.getDeliveredOrders();
      },
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.02,
        ),
        child: Obx(() {
          if (orderController.isDeliveredLoading.isTrue) {
            return const SizedBox(
              height: 200,
              child: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          if (orderController.deliveredOrderList.isEmpty) {
            return Center(child: Text('No orders found'.tr));
          }

          return ListView.separated(
            itemBuilder: (context, index) {
              var order = orderController.deliveredOrderList[index];
              return Container(
                padding: EdgeInsets.all(width * 0.03),
                decoration: BoxDecoration(
                  border: Border.all(color: Appcolors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => OrderDetailScreen(
                              order: order,
                              isCancelRequired: false,
                              orderStatus: "delivered".tr,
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
                              // Order ID and Status
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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

                              // Delivery From/To
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
                                        SizedBox(width: width * 0.02),
                                        Text(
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
                                        Icon(Icons.location_on,
                                            size: width * 0.04),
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

                              // Estimated Arrival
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
                                          'Estimated arrival: '.tr,
                                          style:
                                              TextStyle(fontSize: width * 0.03),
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

                              // Product Details - FIXED SECTION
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
                                      // Product Image
                                      Container(
                                        width: width * 0.2,
                                        height: width * 0.2,
                                        decoration: BoxDecoration(
                                          color: Appcolors.grey,
                                          borderRadius:
                                              BorderRadius.circular(16),
                                        ),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          child: Uri.tryParse(order
                                                          .productImages[0]
                                                          .imageUrl)
                                                      ?.isAbsolute ==
                                                  false
                                              ? Image.network(
                                                  '$SERVER_URL${order.productImages[0].imageUrl}',
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error,
                                                          stackTrace) =>
                                                      Image.asset(Assets
                                                          .noImageAvailable),
                                                )
                                              : Image.asset(
                                                  Assets.noImageAvailable),
                                        ),
                                      ),
                                      SizedBox(width: width * 0.03),

                                      // Product Details - FIXED WITH Expanded
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            // Product Name
                                            Text(
                                              order.name,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: width * 0.04,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            SizedBox(height: height * 0.008),

                                            // Price
                                            Text(
                                              "₹ ${order.price}",
                                              style: TextStyle(
                                                fontSize: width * 0.045,
                                                color: Appcolors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            SizedBox(height: height * 0.008),

                                            // Quantity
                                            RichText(
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: 'Quantity: '.tr,
                                                    style: TextStyle(
                                                      fontSize: width * 0.035,
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: '${order.quantity}',
                                                    style: TextStyle(
                                                      color: Appcolors.black,
                                                      fontSize: width * 0.035,
                                                      fontWeight:
                                                          FontWeight.bold,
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
                    ),
                    SizedBox(height: height * 0.01),

                    // Write a Review Button
                    InkWell(
                      onTap: () {
                        Get.to(() => AddReviewPage(
                              productId: order.id,
                            ));
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.04,
                          vertical: height * 0.012,
                        ),
                        decoration: BoxDecoration(
                          color: Appcolors.forestGreen.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Appcolors.forestGreen,
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.rate_review,
                              color: Appcolors.forestGreen,
                              size: width * 0.045,
                            ),
                            SizedBox(width: width * 0.02),
                            Text(
                              "Write a Review".tr,
                              style: TextStyle(
                                color: Appcolors.forestGreen,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) =>
                SizedBox(height: height * 0.02),
            itemCount: orderController.deliveredOrderList.length,
          );
        }),
      ),
    );
  }
}

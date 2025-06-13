import 'package:bricksnmix/Controller/OrderSummaryController.dart';
import 'package:bricksnmix/Controller/PaymentController.dart';
import 'package:bricksnmix/Custom_Widget/showEmptyAlert.dart';
import 'package:bricksnmix/Screens/OrderFlow/payment_page.dart';
import 'package:bricksnmix/Screens/address/add_address.dart';
import 'package:bricksnmix/Screens/address/select_address.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderSummary extends StatefulWidget {
  const OrderSummary({super.key});

  @override
  State<OrderSummary> createState() => _OrderSummaryState();
}

class _OrderSummaryState extends State<OrderSummary> {
  bool isLoading = false;
  final OrderSummaryController orderSummaryController =
      Get.put(OrderSummaryController());
  final PaymentController paymentController = Get.put(PaymentController());

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Order Summary',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Obx(
        () {
          return orderSummaryController.getSelectedAddressLoading.isTrue &&
                  orderSummaryController.getOrderSummaryLoading.isTrue
              ? const Center(child: CircularProgressIndicator())
              : Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        GetBuilder(
                          init: OrderSummaryController(),
                          builder: (controller) {
                            if (controller.orderSummaryList.isEmpty) {
                              return const Center(
                                  child: Text("No products available"));
                            }

                            return Column(
                              children: [
                                ListView.separated(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) {
                                    return Container(
                                      width: double.infinity,
                                      height: ResponsiveInfo.isMobile(context)
                                          ? 130
                                          : 170,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Appcolors.black26,
                                        ),
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(10)),
                                        color: Appcolors.pureWhite,
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                flex: 1,
                                                child: SizedBox(
                                                  height: 90,
                                                  width: 90,
                                                  child: CachedNetworkImage(
                                                    imageUrl:
                                                        '$SERVER_URL${controller.orderSummaryList[index].productImages}',
                                                    fit: BoxFit.cover,
                                                    placeholder:
                                                        (context, url) =>
                                                            const Center(
                                                      child:
                                                          CircularProgressIndicator(),
                                                    ),
                                                    errorWidget:
                                                        (context, url, error) {
                                                      // Log the error for debugging
                                                      print(
                                                          'Error loading image: $error');
                                                      return Image.asset(Assets
                                                          .noImageAvailable);
                                                    },
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 2,
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              5),
                                                      child: Text(
                                                        controller
                                                            .orderSummaryList[
                                                                index]
                                                            .productName,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontSize: ResponsiveInfo
                                                                  .isMobile(
                                                                      context)
                                                              ? 13
                                                              : 15,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                        textAlign:
                                                            TextAlign.center,
                                                      ),
                                                    ),
                                                    Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(5),
                                                        child: Text(
                                                          "quantity - ${controller.orderSummaryList[index].quantity.toString()}",
                                                          maxLines: 1,
                                                          style: TextStyle(
                                                            fontSize: ResponsiveInfo
                                                                    .isMobile(
                                                                        context)
                                                                ? 11
                                                                : 13,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                          textAlign:
                                                              TextAlign.center,
                                                        )),
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              5),
                                                      child: Text(
                                                        "\$ ${controller.orderSummaryList[index].offerPrice}",
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontSize: ResponsiveInfo
                                                                  .isMobile(
                                                                      context)
                                                              ? 17
                                                              : 19,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                        textAlign:
                                                            TextAlign.center,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                  separatorBuilder: (context, index) =>
                                      Container(
                                    height: 5.0,
                                    color: Colors.transparent,
                                  ),
                                  itemCount: controller.orderSummaryList.length,
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                "Delivery to:",
                                style: TextStyle(
                                  fontSize: ResponsiveInfo.isMobile(context)
                                      ? 20
                                      : 25,
                                  fontWeight: FontWeight.bold,
                                  color: Appcolors.black,
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Get.to(() => const SelectAddress());
                              },
                              child: Container(
                                height: 30,
                                width: 100,
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(5.0),
                                  ),
                                  border: Border.all(color: Appcolors.grey),
                                ),
                                child: const Center(
                                  child: Text(
                                    "Change",
                                    style: TextStyle(
                                      color: Appcolors.forestGreen,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),

                        const SizedBox(
                          height: 10,
                        ),
                        GetBuilder(
                          init: OrderSummaryController(),
                          builder: (controller) {
                            if (controller.getSelectedAddressLoading.isTrue) {
                              return const Center(
                                  child: CircularProgressIndicator());
                            } else if (controller.addressList.isEmpty) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                Get.to(() => const AddAddress());
                              });
                              return const SizedBox.shrink();
                            } else {
                              return Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Appcolors.black26,
                                  ),
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10)),
                                  color: Appcolors.transparent,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        controller.addressList[0].name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Wrap(
                                        spacing: 8.0,
                                        runSpacing: 4.0,
                                        children: [
                                          Text(
                                              "${controller.addressList[0].houseName},"),
                                          Text(
                                              "${controller.addressList[0].city},"),
                                          Text(
                                              "${controller.addressList[0].landmark},"),
                                          Text(
                                              "${controller.addressList[0].state} - ${controller.addressList[0].pincode}"),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        controller.addressList[0].mobile,
                                        style: const TextStyle(),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                        //-----end
                        const SizedBox(height: 15),
                        //---start
                        Container(
                          width: double.infinity,
                          height: ResponsiveInfo.isMobile(context) ? 210 : 240,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Appcolors.black26,
                            ),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10)),
                            color: Appcolors.transparent,
                          ),
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              ResponsiveInfo.isMobile(context) ? 20 : 30,
                              ResponsiveInfo.isMobile(context) ? 5 : 8,
                              ResponsiveInfo.isMobile(context) ? 20 : 30,
                              ResponsiveInfo.isMobile(context) ? 5 : 8,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: ResponsiveInfo.isMobile(context)
                                      ? 10
                                      : 20,
                                ),
                                Text(
                                  "Price Details",
                                  style: TextStyle(
                                    color: Appcolors.black,
                                    fontSize: ResponsiveInfo.isMobile(context)
                                        ? 12
                                        : 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                ),
                                SizedBox(
                                  height: ResponsiveInfo.isMobile(context)
                                      ? 10
                                      : 20,
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1,
                                  color: Appcolors.containercolor,
                                ),
                                SizedBox(
                                  height: ResponsiveInfo.isMobile(context)
                                      ? 10
                                      : 20,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        "Original Price",
                                        style: TextStyle(
                                          color: Appcolors.textcolor3,
                                          fontSize:
                                              ResponsiveInfo.isMobile(context)
                                                  ? 12
                                                  : 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ),
                                    Obx(
                                      () {
                                        return Expanded(
                                          flex: 1,
                                          child: Stack(
                                            children: [
                                              Align(
                                                alignment:
                                                    FractionalOffset.topRight,
                                                child: Text(
                                                  "\$ ${orderSummaryController.actualPrices}",
                                                  style: TextStyle(
                                                    color: Appcolors.textcolor3,
                                                    fontSize:
                                                        ResponsiveInfo.isMobile(
                                                                context)
                                                            ? 12
                                                            : 14,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  maxLines: 1,
                                                ),
                                              )
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height:
                                      ResponsiveInfo.isMobile(context) ? 8 : 30,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        "Offer Price",
                                        style: TextStyle(
                                          color: Appcolors.textcolor3,
                                          fontSize:
                                              ResponsiveInfo.isMobile(context)
                                                  ? 12
                                                  : 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ),
                                    Obx(
                                      () {
                                        return Expanded(
                                          flex: 1,
                                          child: Stack(
                                            children: [
                                              Align(
                                                alignment:
                                                    FractionalOffset.topRight,
                                                child: Text(
                                                  "\$ ${orderSummaryController.offerPrice}",
                                                  style: TextStyle(
                                                    color: Appcolors.textcolor3,
                                                    fontSize:
                                                        ResponsiveInfo.isMobile(
                                                                context)
                                                            ? 12
                                                            : 14,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  maxLines: 1,
                                                ),
                                              )
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height:
                                      ResponsiveInfo.isMobile(context) ? 8 : 30,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        "Quantity",
                                        style: TextStyle(
                                          color: Appcolors.textcolor3,
                                          fontSize:
                                              ResponsiveInfo.isMobile(context)
                                                  ? 12
                                                  : 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Stack(
                                        children: [
                                          Align(
                                            alignment:
                                                FractionalOffset.topRight,
                                            child: Text(
                                              "${orderSummaryController.quantity}",
                                              style: TextStyle(
                                                color: Appcolors.textcolor3,
                                                fontSize:
                                                    ResponsiveInfo.isMobile(
                                                            context)
                                                        ? 12
                                                        : 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              maxLines: 1,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height:
                                      ResponsiveInfo.isMobile(context) ? 8 : 30,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        "Delivery Charge",
                                        style: TextStyle(
                                          color: Appcolors.textcolor3,
                                          fontSize:
                                              ResponsiveInfo.isMobile(context)
                                                  ? 12
                                                  : 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ),
                                    Obx(
                                      () {
                                        return Expanded(
                                          flex: 1,
                                          child: Stack(
                                            children: [
                                              Align(
                                                alignment:
                                                    FractionalOffset.topRight,
                                                child: Text(
                                                  orderSummaryController
                                                              .deliveryCharge ==
                                                          0.0
                                                      ? "Free"
                                                      : "\$ ${orderSummaryController.deliveryCharge}",
                                                  style: TextStyle(
                                                    color: Appcolors.black,
                                                    fontSize:
                                                        ResponsiveInfo.isMobile(
                                                                context)
                                                            ? 12
                                                            : 14,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  maxLines: 1,
                                                ),
                                              )
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: ResponsiveInfo.isMobile(context)
                                      ? 10
                                      : 30,
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1,
                                  color: Appcolors.containercolor,
                                ),
                                SizedBox(
                                  height: ResponsiveInfo.isMobile(context)
                                      ? 10
                                      : 30,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        "SUB TOTAL",
                                        style: TextStyle(
                                          color: Appcolors.black,
                                          fontSize:
                                              ResponsiveInfo.isMobile(context)
                                                  ? 12
                                                  : 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ),
                                    Obx(
                                      () {
                                        return Expanded(
                                          flex: 1,
                                          child: Stack(
                                            children: [
                                              Align(
                                                alignment:
                                                    FractionalOffset.topRight,
                                                child: Text(
                                                  "\$ ${orderSummaryController.totalPrice}",
                                                  style: TextStyle(
                                                    color: Appcolors.black,
                                                    fontSize:
                                                        ResponsiveInfo.isMobile(
                                                                context)
                                                            ? 15
                                                            : 17,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  maxLines: 1,
                                                ),
                                              )
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        //---end
                        const SizedBox(height: 15),
                        GestureDetector(
                          onTap: () {
                            if (orderSummaryController.addressList.isEmpty) {
                              showErrorDialog(context, "Please add address");
                            } else {
                              Get.to(() => PaymentPage(
                                    price: orderSummaryController.offerPrice
                                        .toString(),
                                    quantity: orderSummaryController.quantity
                                        .toString(),
                                    deliveryCharge: orderSummaryController
                                        .deliveryCharge
                                        .toString(),
                                    totalPrice: orderSummaryController
                                        .totalPrice
                                        .toString(),
                                  ));
                            }
                          },
                          child: Container(
                            width: double.infinity,
                            height: ResponsiveInfo.isMobile(context) ? 50 : 60,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Appcolors.forestGreen,
                              ),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(10)),
                              color: Appcolors.forestGreen,
                            ),
                            child: Stack(
                              children: [
                                Align(
                                  alignment: FractionalOffset.center,
                                  child: Text(
                                    "Continue",
                                    style: TextStyle(
                                      fontSize: ResponsiveInfo.isMobile(context)
                                          ? 17
                                          : 17,
                                      color: Appcolors.pureWhite,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        // GestureDetector(
                        //   onTap: () {
                        //     if (orderSummaryController.addressList.isEmpty) {
                        //       showErrorDialog(context, "Please add address");
                        //     } else {
                        //       paymentController.placeOrder();
                        //       // Get.to(() => const OrderRequestedPage());
                        //       Navigator.push(
                        //         context,
                        //         MaterialPageRoute(
                        //           builder: (context) => PaymentScreen(
                        //               totalPrice: orderSummaryController
                        //                   .totalPrice.value),
                        //         ),
                        //       );
                        //     }
                        //   },
                        //   child: Container(
                        //     width: double.infinity,
                        //     height: ResponsiveInfo.isMobile(context) ? 50 : 60,
                        //     decoration: BoxDecoration(
                        //       border: Border.all(
                        //         color: isLoading
                        //             ? Appcolors.buttonDisableColor
                        //             : Appcolors.forestGreen,
                        //       ),
                        //       borderRadius:
                        //           const BorderRadius.all(Radius.circular(10)),
                        //       color: isLoading
                        //           ? Appcolors.buttonDisableColor
                        //           : Appcolors.forestGreen,
                        //     ),
                        //     child: Stack(
                        //       children: [
                        //         Align(
                        //           alignment: FractionalOffset.center,
                        //           child: isLoading
                        //               ? const CircularProgressIndicator(
                        //                   valueColor:
                        //                       AlwaysStoppedAnimation<Color>(
                        //                           Appcolors.navyBlue),
                        //                 )
                        //               : Text(
                        //                   "Place Order",
                        //                   style: TextStyle(
                        //                     fontSize:
                        //                         ResponsiveInfo.isMobile(context)
                        //                             ? 17
                        //                             : 17,
                        //                     color: Appcolors.pureWhite,
                        //                     fontWeight: FontWeight.w600,
                        //                   ),
                        //                 ),
                        //         )
                        //       ],
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                );
        },
      ),
    );
  }
}

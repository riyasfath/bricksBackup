import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Screens/order_summary.dart';
import 'package:bricksnmix/Screens/single_cart_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../designs/ResponsiveInfo.dart';
import '../generated/appColors.dart';
import '../generated/assets.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Cart',
          style: TextStyle(fontWeight: FontWeight.normal, fontSize: 15),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: GetBuilder<CartController>(
        init: CartController(),
        builder: (controller) {
          return Column(
            children: [
              Expanded(
                flex: 5,
                child: Padding(
                  padding:
                      EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 5 : 10),
                  child: ListView.builder(
                    itemCount: 10,
                    //  mention index.length
                    itemBuilder: (BuildContext context, int index) {
                      return GestureDetector(
                        child: Padding(
                          padding: EdgeInsets.all(
                              ResponsiveInfo.isMobile(context) ? 5 : 8),
                          child: Container(
                            width: double.infinity,
                            height: ResponsiveInfo.isMobile(context) ? 170 : 210,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Appcolors.black26,
                              ),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(10)),
                              color: Appcolors.pureWhite,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Image.asset(
                                        Assets.homecategoryCementbag,
                                        width: ResponsiveInfo.isMobile(context)
                                            ? 100
                                            : 120,
                                        height: ResponsiveInfo.isMobile(context)
                                            ? 100
                                            : 120,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(5),
                                            child: Text(
                                              "AAC Blocks",
                                              maxLines: 2,
                                              style: TextStyle(
                                                fontSize:
                                                    ResponsiveInfo.isMobile(context)
                                                        ? 13
                                                        : 15,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(5),
                                            child: Container(
                                              width:
                                                  ResponsiveInfo.isMobile(context)
                                                      ? 120
                                                      : 150,
                                              padding: const EdgeInsets.all(3),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                color: Appcolors.forestGreen,
                                              ),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    flex: 1,
                                                    child: InkWell(
                                                      onTap: () {
                                                        if (controller.quantity.value > 1) {
                                                          controller.updateCartQuantity(
                                                              4, 
                                                              
                                                              // product_id

                                                              controller.quantity.value - 1);
                                                        }
                                                      },
                                                      child: const Icon(
                                                        Icons.remove,
                                                        color: Appcolors.pureWhite,
                                                        size: 16,
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Container(
                                                      margin: const EdgeInsets
                                                          .symmetric(horizontal: 3),
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                        horizontal: 3,
                                                        vertical: 2,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                3),
                                                        color: Appcolors.pureWhite,
                                                      ),
                                                      child: Obx(() => Align(
                                                            alignment:
                                                                FractionalOffset
                                                                    .center,
                                                            child: Text(
                                                              controller.quantity
                                                                  .toString(),
                                                              style: const TextStyle(
                                                                color:
                                                                    Appcolors.black,
                                                                fontSize: 16,
                                                              ),
                                                            ),
                                                          )),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: InkWell(
                                                      onTap: () {
                                                        controller.updateCartQuantity(
                                                            4, 
                                                            
                                                            // product_id


                                                            controller.quantity.value + 1);
                                                      },
                                                      child: const Icon(
                                                        Icons.add,
                                                        color: Appcolors.pureWhite,
                                                        size: 16,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(5),
                                            child: Text(
                                              "Unit Price : 250",
                                              maxLines: 2,
                                              style: TextStyle(
                                                fontSize:
                                                    ResponsiveInfo.isMobile(context)
                                                        ? 13
                                                        : 15,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(5),
                                            child: Obx(() => Text(
                                                  "Total Price : ${controller.quantity.value * 250}",
                                                  maxLines: 2,
                                                  style: TextStyle(
                                                    fontSize: ResponsiveInfo
                                                            .isMobile(context)
                                                        ? 13
                                                        : 15,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                )),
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
                        onTap: () {
                          Get.to(() => const SingleCartItem());
                        },
                      );
                    },
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Card(
                  elevation: 8,
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Obx(() => Text(
                                  "Total Amount : ${controller.quantity.value * 2500}",
                                  style: TextStyle(
                                    fontSize:
                                        ResponsiveInfo.isMobile(context) ? 14 : 17,
                                    color: Appcolors.black87,
                                  ),
                                ))),
                      ),
                      Expanded(
                        flex: 1,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OrderSummary(),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Container(
                              width: double.infinity,
                              height: ResponsiveInfo.isMobile(context) ? 50 : 60,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Appcolors.red,
                                ),
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(10)),
                                color: Appcolors.red,
                              ),
                              child: Stack(
                                children: [
                                  Align(
                                    alignment: FractionalOffset.center,
                                    child: Text(
                                      "Confirm",
                                      style: TextStyle(
                                        fontSize: ResponsiveInfo.isMobile(context)
                                            ? 14
                                            : 17,
                                        color: Appcolors.pureWhite,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          );
        },
      ),
    );
  }
}

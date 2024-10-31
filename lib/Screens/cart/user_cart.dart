import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Screens/OrderFlow/order_summary.dart';
import 'package:bricksnmix/Screens/auth/login.dart';
import 'package:bricksnmix/Screens/cart/delete_bottom_sheet.dart';
import 'package:bricksnmix/Screens/cart/empty_cart.dart';
import 'package:bricksnmix/Screens/product_details_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyCart extends StatefulWidget {
  const MyCart({super.key});

  @override
  State<MyCart> createState() => _MyCartState();
}

class _MyCartState extends State<MyCart> {
  List<TextEditingController> quantityControllers = [];
  List<bool> buttonVisibility = [];
  final CartController cartController = Get.put(CartController());
  final ProductDetailsController productDetailsController =
      Get.put(ProductDetailsController());

  void initializeControllers() {
    if (quantityControllers.length != cartController.cartList.length) {
      quantityControllers.clear();
      buttonVisibility.clear();

      for (var i = 0; i < cartController.cartList.length; i++) {
        var controller = TextEditingController(
          text: cartController.cartList[i].quantity.toString(),
        );

        controller.addListener(() {
          setState(() {
            buttonVisibility[i] = controller.text.isNotEmpty;
          });
        });

        quantityControllers.add(controller);
        buttonVisibility.add(false);
      }
    }
  }

  @override
  void dispose() {
    for (var controller in quantityControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;

    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    final LoginController loginController = Get.find<LoginController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Cart',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: false,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await cartController.getCartProduct();
        },
        child: Padding(
          padding: const EdgeInsets.only(
            left: 14,
            right: 14,
          ),
          child: GetBuilder<CartController>(
            init: CartController(),
            builder: (controller) {
              return Obx(
                () {
                  if (controller.cartDataLoading.isTrue) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  initializeControllers();
                  if (loginController.checkingIsLoggedIn.isFalse) {
                    Future.microtask(() => Get.to(() => const Login()));
                    return const SizedBox();
                  } else if (controller.cartList.isEmpty) {
                    controller.onInit();
                    return const EmptyCart();
                  } else {
                    return ListView.separated(
                      itemBuilder: (context, index) {
                        var cartItem = controller.cartList[index];
                        return Container(
                          width: double.infinity,
                          height: height * 0.16,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Appcolors.grey),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: height * 0.2,
                                  width: width * 0.36,
                                  child: controller.cartList[index]
                                                  .productImages !=
                                              null &&
                                          Uri.tryParse(controller
                                                      .cartList[index]
                                                      .productImages!)
                                                  ?.isAbsolute ==
                                              false
                                      ? Image.network(
                                          '$SERVER_URL${controller.cartList[index].productImages}',
                                          // height: 100,
                                          // width: 100,
                                          // fit: BoxFit.cover,
                                          width: 100,
                                          fit: BoxFit.fitHeight,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  Image.asset(
                                            Assets.noImageAvailable,
                                            height: 100,
                                            width: 100,
                                            fit: BoxFit.fill,
                                          ),
                                        )
                                      : Image.asset(
                                          Assets.noImageAvailable,
                                          height: 100,
                                          width: 100,
                                          fit: BoxFit.fill,
                                        ),
                                ),
                                SizedBox(
                                  height: double.infinity,
                                  width: width * 0.40,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          productDetailsController
                                              .getSingleProduct(
                                                  cartItem.productId);
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  ProductDetailsPage(
                                                prodId: cartItem.productId,
                                              ),
                                            ),
                                          );
                                        },
                                        child: Text(
                                          cartItem.productName,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height: height * 0.001,
                                      ),
                                      Text(
                                        "💲${cartItem.totalPrice.toStringAsFixed(2)}",
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(
                                        height: height * 0.01,
                                      ),
                                      Row(
                                        children: [
                                          Visibility(
                                            visible: cartItem.quantity >=
                                                cartItem.minOrderQuantity,
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 3,
                                                      vertical: 2),
                                              decoration: BoxDecoration(
                                                color:
                                                    Appcolors.greeyWithOpacity,
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                              child: const Row(
                                                children: [
                                                  Icon(
                                                    Icons.local_shipping,
                                                    color:
                                                        Appcolors.forestGreen,
                                                    size: 15,
                                                  ),
                                                  SizedBox(width: 4),
                                                  Text(
                                                    'Free Shipping',
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color:
                                                          Appcolors.forestGreen,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Visibility(
                                            visible: cartItem.quantity <
                                                cartItem.minOrderQuantity,
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 3,
                                                      vertical: 2),
                                              decoration: BoxDecoration(
                                                color: Appcolors.redWithOpacity,
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                              child: const Row(
                                                children: [
                                                  Icon(
                                                    Icons.warning,
                                                    color: Appcolors.red,
                                                    size: 15,
                                                  ),
                                                  SizedBox(
                                                    width: 4,
                                                  ),
                                                  Text(
                                                    'D.charges apply',
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Appcolors.red,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: height * 0.01,
                                      ),

                                      Row(
                                        children: [
                                          SizedBox(
                                            height: height * 0.035,
                                            width: width * 0.2,
                                            child: TextField(
                                              controller: TextEditingController(
                                                  text: cartItem.quantity
                                                      .toString()),
                                              textAlign: TextAlign.center,
                                              //readOnly: true,
                                              decoration: InputDecoration(
                                                border:
                                                    const OutlineInputBorder(),
                                                contentPadding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 2.0),
                                                isDense: true,
                                                suffixIcon: IconButton(
                                                  icon: const Icon(
                                                      Icons.arrow_drop_down),
                                                  onPressed: () {
                                                    showMenu(
                                                      context: context,
                                                      position:
                                                          const RelativeRect
                                                              .fromLTRB(
                                                              100, 100, 0, 0),
                                                      items: [
                                                        const PopupMenuItem<
                                                            int>(
                                                          value: 1,
                                                          child: Text(
                                                            '1',
                                                            style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: Appcolors
                                                                    .black),
                                                          ),
                                                        ),
                                                        const PopupMenuItem<
                                                            int>(
                                                          value: 2,
                                                          child: Text(
                                                            '2',
                                                            style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: Appcolors
                                                                    .black),
                                                          ),
                                                        ),
                                                        const PopupMenuItem<
                                                            int>(
                                                          value: 3,
                                                          child: Text(
                                                            '3',
                                                            style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: Appcolors
                                                                    .black),
                                                          ),
                                                        ),
                                                        const PopupMenuItem<
                                                            int>(
                                                          value: -1,
                                                          child: Text(
                                                            'More',
                                                            style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: Appcolors
                                                                    .black),
                                                          ),
                                                        ),
                                                      ],
                                                    ).then((value) {
                                                      if (value != null) {
                                                        if (value == -1) {
                                                          showDialog(
                                                            // ignore: use_build_context_synchronously
                                                            context: context,
                                                            builder:
                                                                (BuildContext
                                                                    context) {
                                                              return AlertDialog(
                                                                title:
                                                                    const Text(
                                                                  "Enter Quantity",
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        20,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    color: Appcolors
                                                                        .black,
                                                                  ),
                                                                ),
                                                                content:
                                                                    TextField(
                                                                  controller:
                                                                      quantityControllers[
                                                                          index],
                                                                  keyboardType:
                                                                      TextInputType
                                                                          .number,
                                                                  decoration:
                                                                      const InputDecoration(
                                                                    border:
                                                                        OutlineInputBorder(),
                                                                  ),
                                                                ),
                                                                actions: [
                                                                  TextButton(
                                                                    onPressed: () =>
                                                                        Navigator.of(context)
                                                                            .pop(),
                                                                    child:
                                                                        const Text(
                                                                      'Cancel',
                                                                      style:
                                                                          TextStyle(
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                        color: Appcolors
                                                                            .black,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  TextButton(
                                                                    onPressed:
                                                                        () {
                                                                      int?
                                                                          customQuantity =
                                                                          int.tryParse(
                                                                              quantityControllers[index].text);
                                                                      if (customQuantity !=
                                                                          null) {
                                                                        controller
                                                                            .updateCartQuantity(
                                                                          controller
                                                                              .cartList[index]
                                                                              .productId,
                                                                          customQuantity,
                                                                        );

                                                                        setState(
                                                                            () {
                                                                          buttonVisibility[index] =
                                                                              false;
                                                                          quantityControllers[index].text =
                                                                              customQuantity.toString();
                                                                        });

                                                                        Navigator.of(context)
                                                                            .pop();
                                                                      }
                                                                    },
                                                                    child:
                                                                        const Text(
                                                                      'Update',
                                                                      style: TextStyle(
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          color:
                                                                              Appcolors.black),
                                                                    ),
                                                                  ),
                                                                ],
                                                              );
                                                            },
                                                          );
                                                        } else {
                                                          controller
                                                              .updateCartQuantity(
                                                            controller
                                                                .cartList[index]
                                                                .productId,
                                                            value,
                                                          );

                                                          setState(() {
                                                            buttonVisibility[
                                                                index] = false;
                                                            quantityControllers[
                                                                        index]
                                                                    .text =
                                                                value
                                                                    .toString();
                                                          });
                                                        }
                                                      }
                                                    });
                                                  },
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      // Row(
                                      //   children: [
                                      //     SizedBox(
                                      //       height: height * 0.035,
                                      //       width: width * 0.14,
                                      //       child: TextField(
                                      //         controller:
                                      //             quantityControllers[index],
                                      //         decoration: const InputDecoration(
                                      //           border: OutlineInputBorder(),
                                      //           isDense: true,
                                      //           contentPadding:
                                      //               EdgeInsets.symmetric(
                                      //                   vertical: 2.0),
                                      //         ),
                                      //         keyboardType:
                                      //             TextInputType.number,
                                      //         textAlign: TextAlign.center,
                                      //         onChanged: (value) {
                                      //           setState(() {
                                      //             buttonVisibility[index] =
                                      //                 value.isNotEmpty &&
                                      //                     int.tryParse(value) !=
                                      //                         null &&
                                      //                     int.parse(value) !=
                                      //                         cartItem.quantity;
                                      //           });
                                      //         },
                                      //       ),
                                      //     ),
                                      //     SizedBox(width: width * 0.015),
                                      //     SizedBox(
                                      //       height:
                                      //           30, // Set a consistent height
                                      //       child: buttonVisibility[index]
                                      //           ? ElevatedButton(
                                      //               style: ElevatedButton
                                      //                   .styleFrom(
                                      //                 backgroundColor:
                                      //                     Appcolors.forestGreen,
                                      //                 minimumSize:
                                      //                     const Size(30, 20),
                                      //               ),
                                      //               onPressed: () {
                                      //                 int newQuantity = int.parse(
                                      //                     quantityControllers[
                                      //                             index]
                                      //                         .text);
                                      //                 controller
                                      //                     .updateCartQuantity(
                                      //                   controller
                                      //                       .cartList[index]
                                      //                       .productId,
                                      //                   newQuantity,
                                      //                 );

                                      //                 setState(() {
                                      //                   buttonVisibility[
                                      //                       index] = false;
                                      //                   quantityControllers[
                                      //                               index]
                                      //                           .text =
                                      //                       newQuantity
                                      //                           .toString();
                                      //                 });
                                      //               },
                                      //               child: const Text(
                                      //                 'Update',
                                      //                 style: TextStyle(
                                      //                   color:
                                      //                       Appcolors.pureWhite,
                                      //                   fontSize: 12,
                                      //                   fontWeight:
                                      //                       FontWeight.bold,
                                      //                 ),
                                      //               ),
                                      //             )
                                      //           : const SizedBox
                                      //               .shrink(), // Leave space for the button
                                      //     ),
                                      //   ],
                                      // )
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: width * 0.09,
                                ),
                                SizedBox(
                                  height: double.infinity,
                                  width: width * 0.02,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          showDeleteBottomSheet(
                                            context,
                                            cartItem,
                                          );
                                          // showDeleteCartDialog(
                                          //   context,
                                          //   controller.cartList[index].productId,
                                          // );
                                        },
                                        child: const Icon(
                                          Icons.close,
                                          size: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 16),
                      itemCount: controller.cartList.length,
                    );
                  }
                },
              );
            },
          ),
        ),
      ),
      // bottom
      bottomNavigationBar: Obx(
        () {
          return cartController.cartList.isEmpty
              ? const SizedBox.shrink()
              : Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Get.to(() => const OrderSummary());
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Appcolors.forestGreen,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Buy Now',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Appcolors.pureWhite,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                );
        },
      ),
      //end
    );
  }
}

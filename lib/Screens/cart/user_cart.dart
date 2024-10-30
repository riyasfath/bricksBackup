import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Screens/OrderFlow/order_summary.dart';
import 'package:bricksnmix/Screens/cart/delete_bottom_sheet.dart';
import 'package:bricksnmix/Screens/cart/empty_cart.dart';
import 'package:bricksnmix/Screens/product_details_page.dart';
import 'package:bricksnmix/domain/Hive/cart_item.dart';
import 'package:bricksnmix/domain/cartmodel.dart';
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
  final LoginController loginController = Get.find<LoginController>();
  final ProductDetailsController productDetailsController =
      Get.put(ProductDetailsController());

  void initializeControllers() {
    final currentCartList = loginController.checkingIsLoggedIn.isTrue
        ? cartController.cartList
        : cartController.hiveCartList;

    if (quantityControllers.length != currentCartList.length) {
      quantityControllers.clear();
      buttonVisibility.clear();

      for (var i = 0; i < currentCartList.length; i++) {
        var quantity = currentCartList[i] is CartModel
            ? (currentCartList[i] as CartModel).quantity
            : (currentCartList[i] as CartItem).quantity;

        var controller = TextEditingController(
          text: quantity.toString(),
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
                    if (controller.hiveCartList.isEmpty) {
                      controller.onInit();
                      return const EmptyCart();
                    } else {
                      return ListView.separated(
                        itemBuilder: (context, index) {
                          // var cartItem = controller.cartList[index];
                          dynamic cartItem =
                              loginController.checkingIsLoggedIn.isTrue
                                  ? controller.cartList[index]
                                  : controller.hiveCartList[index];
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
                                    // color: Colors.red,
                                    height: height * 0.2,
                                    width: width * 0.32,

                                    child: cartItem.productImages != null &&
                                            Uri.tryParse(
                                                        cartItem.productImages!)
                                                    ?.isAbsolute ==
                                                false
                                        ? Image.network(
                                            '$SERVER_URL${cartItem.productImages}',
                                            height: 100,
                                            width: 100,
                                            fit: BoxFit.cover,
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
                                    width: width * 0.02,
                                  ),
                                  SizedBox(
                                    height: double.infinity,
                                    width: width * 0.40,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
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
                                        // Row(
                                        //   children: [
                                        //     Visibility(
                                        //       visible: cartItem.quantity >=
                                        //           cartItem.minOrderQuantity,
                                        //       child: Container(
                                        //         padding:
                                        //             const EdgeInsets.symmetric(
                                        //                 horizontal: 3,
                                        //                 vertical: 2),
                                        //         decoration: BoxDecoration(
                                        //           color:
                                        //               Appcolors.greeyWithOpacity,
                                        //           borderRadius:
                                        //               BorderRadius.circular(4),
                                        //         ),
                                        //         child: const Row(
                                        //           children: [
                                        //             Icon(
                                        //               Icons.local_shipping,
                                        //               color:
                                        //                   Appcolors.forestGreen,
                                        //               size: 15,
                                        //             ),
                                        //             SizedBox(width: 4),
                                        //             Text(
                                        //               'Free Shipping',
                                        //               style: TextStyle(
                                        //                 fontSize: 10,
                                        //                 fontWeight:
                                        //                     FontWeight.bold,
                                        //                 color:
                                        //                     Appcolors.forestGreen,
                                        //               ),
                                        //             ),
                                        //           ],
                                        //         ),
                                        //       ),
                                        //     ),
                                        //     Visibility(
                                        //       visible: cartItem.quantity <
                                        //           cartItem.minOrderQuantity,
                                        //       child: Container(
                                        //         padding:
                                        //             const EdgeInsets.symmetric(
                                        //                 horizontal: 3,
                                        //                 vertical: 2),
                                        //         decoration: BoxDecoration(
                                        //           color: Appcolors.redWithOpacity,
                                        //           borderRadius:
                                        //               BorderRadius.circular(4),
                                        //         ),
                                        //         child: const Row(
                                        //           children: [
                                        //             Icon(
                                        //               Icons.warning,
                                        //               color: Appcolors.red,
                                        //               size: 15,
                                        //             ),
                                        //             SizedBox(
                                        //               width: 4,
                                        //             ),
                                        //             Text(
                                        //               'D.charges apply',
                                        //               style: TextStyle(
                                        //                 fontSize: 10,
                                        //                 fontWeight:
                                        //                     FontWeight.bold,
                                        //                 color: Appcolors.red,
                                        //               ),
                                        //             ),
                                        //           ],
                                        //         ),
                                        //       ),
                                        //     ),
                                        //   ],
                                        // ),
                                        SizedBox(
                                          height: height * 0.01,
                                        ),
                                        Row(
                                          children: [
                                            SizedBox(
                                              height: height * 0.035,
                                              width: width * 0.14,
                                              child: TextField(
                                                controller:
                                                    quantityControllers[index],
                                                decoration:
                                                    const InputDecoration(
                                                  border: OutlineInputBorder(),
                                                  isDense: true,
                                                  contentPadding:
                                                      EdgeInsets.symmetric(
                                                          vertical: 2.0),
                                                ),
                                                keyboardType:
                                                    TextInputType.number,
                                                textAlign: TextAlign.center,
                                                onChanged: (value) {
                                                  setState(() {
                                                    buttonVisibility[index] =
                                                        value.isNotEmpty &&
                                                            int.tryParse(
                                                                    value) !=
                                                                null &&
                                                            int.parse(value) !=
                                                                cartItem
                                                                    .quantity;
                                                  });
                                                },
                                              ),
                                            ),
                                            SizedBox(width: width * 0.015),
                                            SizedBox(
                                              height:
                                                  30, // Set a consistent height
                                              child: buttonVisibility[index]
                                                  ? ElevatedButton(
                                                      style: ElevatedButton
                                                          .styleFrom(
                                                        backgroundColor:
                                                            Appcolors
                                                                .forestGreen,
                                                        minimumSize:
                                                            const Size(30, 20),
                                                      ),
                                                      onPressed: () {
                                                        int newQuantity = int.parse(
                                                            quantityControllers[
                                                                    index]
                                                                .text);
                                                        controller
                                                            .updateCartQuantity(
                                                          controller
                                                              .cartList[index]
                                                              .productId,
                                                          newQuantity,
                                                        );

                                                        setState(() {
                                                          buttonVisibility[
                                                              index] = false;
                                                          quantityControllers[
                                                                      index]
                                                                  .text =
                                                              newQuantity
                                                                  .toString();
                                                        });
                                                      },
                                                      child: const Text(
                                                        'Update',
                                                        style: TextStyle(
                                                          color: Appcolors
                                                              .pureWhite,
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    )
                                                  : const SizedBox.shrink(),
                                            ),
                                          ],
                                        )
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            showDeleteBottomSheet(
                                              context,
                                              cartItem.productImages,
                                              cartItem.productName,
                                              cartItem.totalPrice,
                                              cartItem.productId,
                                              cartItem.quantity,
                                            );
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
                        itemCount: loginController.checkingIsLoggedIn.isTrue
                            ? controller.cartList.length
                            : controller.hiveCartList.length,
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
            final isUserLoggedIn = loginController.checkingIsLoggedIn.isTrue;
            final isCartEmpty = isUserLoggedIn
                ? cartController.cartList.isEmpty
                : cartController.hiveCartList.isEmpty;

            return isCartEmpty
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
        )

        //end
        );
  }
}

import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Custom_Widget/popups/cart_delete_popup.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/OrderFlow/order_summary.dart';
import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/Screens/cart/empty_cart.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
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
    final AccessController accessController = Get.find<AccessController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Cart',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: false,
      ),
      backgroundColor: Colors.white,
      body: GetBuilder<CartController>(
        init: CartController(),
        builder: (controller) {
          return Obx(
            () {
              if (controller.cartDataLoading.isTrue) {
                return const Center(child: CircularProgressIndicator());
              }

              initializeControllers();

              if (accessController.checkingIsLoggedIn.isFalse) {
                Future.microtask(() => Get.to(() => const Login()));
                return const SizedBox();
              } else if (controller.cartList.isEmpty) {
                controller.onInit();
                return const EmptyCart();
              } else {
                return ListView.separated(
                  padding: const EdgeInsets.all(10.0),
                  itemCount: controller.cartList.length,
                  separatorBuilder: (context, index) => const Divider(
                    color: Appcolors.dividerColor,
                    thickness: 1,
                    indent: 20,
                    endIndent: 20,
                  ),
                  itemBuilder: (context, index) {
                    var cartItem = controller.cartList[index];

                    return Container(
                      color: Appcolors.pureWhite,
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // -----------Product Image------------- //
                          SizedBox(
                            height: 100,
                            width: 100,
                            child: controller.cartList[index].productImages !=
                                        null &&
                                    Uri.tryParse(controller
                                                .cartList[index].productImages!)
                                            ?.isAbsolute ==
                                        false
                                ? Image.network(
                                    '$SERVER_URL${controller.cartList[index].productImages}',
                                    height: 100,
                                    width: 100,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            Image.asset(
                                      Assets.noImageAvailable,
                                      height: 100,
                                      width: 100,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : Image.asset(
                                    Assets.noImageAvailable,
                                    height: 100,
                                    width: 100,
                                    fit: BoxFit.cover,
                                  ),
                          ),

                          SizedBox(width: width * 0.05),
                          // -----------Product Details------------- //
                          SizedBox(
                            width: width * 0.55,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () {
                                    productDetailsController
                                        .getSingleProduct(cartItem.productId);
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
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                const Text(
                                  "Description",
                                  // cartItem.description,
                                  style: TextStyle(
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    RatingBar.builder(
                                      initialRating:
                                          3.4, //cartItem.rating ?? 0.0,
                                      minRating: 1,
                                      direction: Axis.horizontal,
                                      allowHalfRating: true,
                                      itemCount: 5,
                                      ignoreGestures: true,
                                      itemSize: 18,
                                      itemBuilder: (context, _) => const Icon(
                                        Icons.star,
                                        color: Appcolors.forestGreen,
                                      ),
                                      onRatingUpdate: (rating) {
                                        print(rating);
                                      },
                                    ),
                                    const SizedBox(width: 8),
                                    const Text(
                                      "4.0", //cartItem.rating ?? 0.0,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Appcolors.forestGreen,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 8),
                                // --------Shipping and Discount Info--------- //

                                Row(
                                  children: [
                                    Visibility(
                                      visible: cartItem.quantity >=
                                          cartItem.minOrderQuantity,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 3, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: Appcolors.greeyWithOpacity,
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                        child: const Row(
                                          children: [
                                            Icon(
                                              Icons.local_shipping,
                                              color: Appcolors.forestGreen,
                                              size: 15,
                                            ),
                                            SizedBox(width: 4),
                                            Text(
                                              'Free Shipping',
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                                color: Appcolors.forestGreen,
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
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 3, vertical: 2),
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
                                                fontWeight: FontWeight.bold,
                                                color: Appcolors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: Appcolors.orangeWithOpacity,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: const Text(
                                        "Disc %",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 10,
                                          color: Appcolors.orange,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 5),
                                // --------Price and Quantity Row----------- //
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Quantity Text Field
                                    // Quantity Text Field and Update Button
                                    Column(
                                      children: [
                                        SizedBox(
                                          height: height * 0.035,
                                          width: width * 0.15,
                                          child: TextField(
                                            controller:
                                                quantityControllers[index],
                                            decoration: const InputDecoration(
                                              border: OutlineInputBorder(),
                                              isDense: true,
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      vertical: 5.0),
                                            ),
                                            keyboardType: TextInputType.number,
                                            textAlign: TextAlign.center,
                                            onChanged: (value) {
                                              setState(() {
                                                buttonVisibility[index] =
                                                    value.isNotEmpty &&
                                                        int.tryParse(value) !=
                                                            null &&
                                                        int.parse(value) !=
                                                            cartItem.quantity;
                                              });
                                            },
                                          ),
                                        ),
                                        // Inside the Visibility for the Update button
                                        Visibility(
                                          visible: buttonVisibility[index],
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.only(top: 4.0),
                                            child: ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    Appcolors.forestGreen,
                                              ),
                                              onPressed: () {
                                                int newQuantity = int.parse(
                                                    quantityControllers[index]
                                                        .text);
                                                controller.updateCartQuantity(
                                                  controller.cartList[index]
                                                      .productId,
                                                  newQuantity,
                                                );

                                                // Reset button visibility after updating
                                                setState(() {
                                                  buttonVisibility[index] =
                                                      false;
                                                  quantityControllers[index]
                                                          .text =
                                                      newQuantity.toString();
                                                });
                                              },
                                              child: const Text(
                                                'Update',
                                                style: TextStyle(
                                                  color: Appcolors.pureWhite,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    // Price Text
                                    Column(
                                      children: [
                                        Text(
                                          " 💲${cartItem.pricePerItem.toStringAsFixed(2)}",
                                          style: const TextStyle(
                                            fontSize: 10,
                                          ),
                                        ),
                                        Text(
                                          " 💲${cartItem.totalPrice.toStringAsFixed(2)}",
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),

                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.add_box,
                                          size: 18,
                                          color: Appcolors.darkGrey,
                                        ),
                                        const SizedBox(width: 4),
                                        InkWell(
                                          onTap: () {
                                            // Handle buy now functionality
                                            //print("Buy Now button pressed");
                                          },
                                          child: const Text(
                                            "Buy Now",
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color: Appcolors.darkGrey,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      width: 4,
                                    ),
                                    const Text(
                                      "|",
                                      style: TextStyle(
                                        color: Appcolors.darkGrey,
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 4,
                                    ),
                                    InkWell(
                                      onTap: () {
                                        showDeleteCartDialog(
                                          context,
                                          controller.cartList[index].productId,
                                        );
                                      },
                                      child: const Icon(
                                        Icons.delete_outline,
                                        size: 18,
                                        color: Appcolors.darkGrey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }
            },
          );
        },
      ),
      // Bottom Navigation for Checkout
      bottomNavigationBar: Obx(
        () {
          return cartController.cartList.isEmpty
              ? const SizedBox.shrink()
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Get.to(() => const OrderSummary());
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Proceed to Checkout',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Get.to(() => const HomeScreen());
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Continue Shopping',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
        },
      ),
      // end
    );
  }
}

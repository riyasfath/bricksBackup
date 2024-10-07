import 'package:bricksnmix/Bindings/order_summary_binding.dart';
import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Custom_Widget/popups/cart_delete_popup.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/OrderFlow/order_summary.dart';
import 'package:bricksnmix/Screens/cart/empty_cart.dart';
import 'package:bricksnmix/Screens/product_details_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class UserCart extends StatefulWidget {
  const UserCart({super.key});

  @override
  State<UserCart> createState() => _UserCartState();
}

class _UserCartState extends State<UserCart> {
  String SERVER_URL = dotenv.env['SERVER_URL']!;
  List<TextEditingController> quantityControllers = [];
  List<bool> buttonVisibility = [];
  final CartController cartController = Get.put(CartController());
  final ProductDetailsController productDetailsController =
      Get.put(ProductDetailsController());

  // Minimum quantity set to 5
  final int minOrderQuantity = 5;

  void initializeControllers() {
    if (quantityControllers.isEmpty && cartController.cartList.isNotEmpty) {
      for (var i = 0; i < cartController.cartList.length; i++) {
        var controller = TextEditingController(
          text: cartController.cartList[i].quantity.toString(),
        );

        // Add a listener for each controller to handle text changes
        controller.addListener(() {
          setState(() {
            // Show button only if the text is not empty for the current index
            buttonVisibility[i] = controller.text.isNotEmpty;
          });
        });

        quantityControllers.add(controller);
        buttonVisibility
            .add(false); // Initialize button visibility for each item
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
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Cart',
          style: TextStyle(
            fontWeight: FontWeight.normal,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.to(() => const HomeScreen());
          },
        ),
      ),
      backgroundColor: Appcolors.cartColor,
      body: GetBuilder(
        init: CartController(),
        builder: (controller) {
          print("----- start-");
          print(
              '$SERVER_URL${controller.cartList[0].productImages[0].startsWith('/') ? '' : '/'}${controller.cartList[0].productImages[0]}');
          print("----end");
          return Obx(
            () {
              if (controller.cartDataLoading.isTrue) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              initializeControllers();

              if (controller.cartList.isEmpty) {
                return const EmptyCart();
              } else {
                return ListView.separated(
                  separatorBuilder: (context, index) => Container(
                    height: 1.0,
                    color: Colors.transparent,
                  ),
                  itemCount: controller.cartList.length,
                  itemBuilder: (context, index) {
                    var cartItem = controller.cartList[index]; //cartItem
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: IntrinsicHeight(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Appcolors.pureWhite,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: width * 0.35,
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      controller.cartList[index].productImages
                                                  .isNotEmpty &&
                                              controller.cartList[index]
                                                      .productImages[0] !=
                                                  null &&
                                              Uri.tryParse(controller
                                                          .cartList[index]
                                                          .productImages[0])
                                                      ?.isAbsolute ==
                                                  true
                                          ? Image.network(
                                              '$SERVER_URL${controller.cartList[index].productImages[0]}',
                                              width: width * 0.35,
                                              height: height * 0.14,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error,
                                                      stackTrace) =>
                                                  Image.asset(
                                                Assets.noImageAvailable,
                                                width: width * 0.35,
                                                height: height * 0.14,
                                              ),
                                            )
                                          : Image.asset(
                                              Assets.noImageAvailable,
                                              width: width * 0.35,
                                              height: height * 0.14,
                                            ),

                                      const SizedBox(
                                        height: 4.0,
                                      ),
                                      // Quantity TextField
                                      SizedBox(
                                        height: height * 0.045,
                                        width: width * 0.25,
                                        child: TextField(
                                          controller:
                                              quantityControllers[index],
                                          decoration: const InputDecoration(
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                                    vertical: 5,
                                                    horizontal:
                                                        5), // Adjust padding

                                            border: OutlineInputBorder(),
                                          ),
                                        ),
                                      ),
                                      // Conditional message for minimum quantity (minOrderQuantity = 5)
                                      Visibility(
                                        visible: cartItem.quantity <
                                            minOrderQuantity,
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(top: 8.0),
                                          child: Text(
                                            "Less than min.quantity. Delivery charges apply.",
                                            style: const TextStyle(
                                              color: Colors.red,
                                              fontSize: 10,
                                            ),
                                            textAlign: TextAlign.start,
                                          ),
                                        ),
                                      ),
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
                                              controller.updateCartQuantity(
                                                controller
                                                    .cartList[index].productId,
                                                int.parse(
                                                    quantityControllers[index]
                                                        .text),
                                              );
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
                                      const SizedBox(
                                        height: 8.0,
                                      ),
                                      InkWell(
                                        onTap: () {
                                          showDeleteCartDialog(
                                            context,
                                            controller
                                                .cartList[index].productId,
                                          );
                                        },
                                        child: Container(
                                          height: height * 0.05,
                                          width: width * width,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: Appcolors.grey),
                                            borderRadius:
                                                BorderRadius.circular(3),
                                          ),
                                          child: const Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Icon(Icons.delete),
                                              Text("Remove"),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: width * 0.55,
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          productDetailsController
                                              .getSingleProduct(
                                            controller
                                                .cartList[index].productId,
                                          );
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  ProductDetailsPage(
                                                prodId: controller
                                                    .cartList[index].productId,
                                              ),
                                            ),
                                          );
                                        },
                                        child: Text(
                                          controller
                                              .cartList[index].productName,
                                          style: const TextStyle(
                                            fontSize: 20,
                                            color: Appcolors.black,
                                          ),
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          RatingBar.builder(
                                            initialRating: 3.4,
                                            minRating: 1,
                                            direction: Axis.horizontal,
                                            allowHalfRating: true,
                                            itemCount: 5,
                                            ignoreGestures: true,
                                            itemSize: 20,
                                            itemBuilder: (context, _) =>
                                                const Icon(
                                              Icons.star,
                                              color: Appcolors.forestGreen,
                                            ),
                                            onRatingUpdate: (rating) {
                                              print(rating);
                                            },
                                          ),
                                          // const SizedBox(width: 8),
                                          const Text(
                                            "(50 reviews)",
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Text("56%"),
                                          Text("440"),
                                          Text(
                                            controller
                                                .cartList[index].totalPrice
                                                .toString(),
                                            style: const TextStyle(
                                              color: Appcolors.black,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Container(
                                        height: height * 0.05,
                                        width: width * 0.4,
                                        decoration: BoxDecoration(
                                          border:
                                              Border.all(color: Appcolors.grey),
                                          borderRadius:
                                              BorderRadius.circular(3),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                print("add button pressed");
                                              },
                                              child: const Icon(Icons.add_box),
                                            ),
                                            const Text("Buy Now")
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              }
            },
          );
        },
      ),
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
                        flex: 1,
                        child: ElevatedButton(
                          onPressed: () {
                            // Get.to(() => const OrderSummary());
                            Get.to(() => const OrderSummary(), binding: OrderSummaryBinding());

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
                              color: Appcolors.pureWhite,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 1,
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
                              color: Appcolors.pureWhite,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
        },
      ),
    );
  }
}

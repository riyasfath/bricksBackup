import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Custom_Widget/popups/cart_delete_popup.dart';
import 'package:bricksnmix/Screens/order_summary.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class UserCart extends StatefulWidget {
  const UserCart({super.key});

  @override
  State<UserCart> createState() => _UserCartState();
}

class _UserCartState extends State<UserCart> {
  List<TextEditingController> quantityControllers = [];
  final CartController cartController = Get.put(CartController());
  bool isButtonVisible = false;

  void initializeControllers() {
    // Initialize controllers only if they are not already initialized and stockList is loaded
    if (quantityControllers.isEmpty && cartController.cartList.isNotEmpty) {
      for (var i = 0; i < cartController.cartList.length; i++) {
        quantityControllers.add(TextEditingController(
          text: cartController.cartList[i].quantity.toString(),
        ));
      }
    }
  }

  @override
  void initState() {
    super.initState();
    // quantityController.addListener(() {
    //   setState(() {
    //     isButtonVisible = quantityController.text.isNotEmpty;
    //   });
    // });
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
            Navigator.pop(context);
          },
        ),
      ),
      backgroundColor: Appcolors.cartColor,
      body: GetBuilder(
        init: CartController(),
        builder: (controller) {
          return Obx(
            () {
              if (controller.cartDataLoading.isTrue) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              initializeControllers();

              return ListView.separated(
                separatorBuilder: (context, index) => Container(
                  height: 1.0,
                  color: Colors.transparent,
                ),
                itemCount: controller.cartList.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: height * 0.30,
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
                              height: double.infinity,
                              width: width * 0.35,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Image.asset(
                                    Assets.noImageAvailable,
                                    width: width * width,
                                    height: height * 0.14,
                                  ),
                                  // -----starting----

                                  Container(
                                    height: height * 0.04,
                                    width: width * 0.25,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Appcolors.grey),
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                    child: Center(
                                      // Center the TextField inside the Container
                                      child: TextField(
                                        controller: quantityControllers[index],
                                        decoration: const InputDecoration(
                                          border: InputBorder.none,
                                          // Adjust padding to make the text vertically centered
                                          contentPadding: EdgeInsets.symmetric(
                                              vertical: 0.0),
                                        ),
                                        keyboardType: TextInputType.number,
                                        // Align text horizontally to the center
                                        textAlign: TextAlign.center,
                                        // Align text vertically to the center
                                        textAlignVertical:
                                            TextAlignVertical.center,
                                      ),
                                    ),
                                  ),

                                  // -----ending--------

                                  InkWell(
                                    onTap: () {
                                      showDeleteCartDialog(
                                        context,
                                        controller.cartList[index].productId,
                                      );
                                    },
                                    child: Container(
                                      height: height * 0.05,
                                      width: width * width,
                                      decoration: BoxDecoration(
                                        border:
                                            Border.all(color: Appcolors.grey),
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                      child: const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          const Icon(Icons.delete),
                                          const Text("Remove")
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            SizedBox(
                              height: double.infinity,
                              width: width * 0.55,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(controller.cartList[index].productName),
                                  Row(
                                    children: [
                                      RatingBar.builder(
                                        initialRating: 3.4,
                                        minRating: 1,
                                        direction: Axis.horizontal,
                                        allowHalfRating: true,
                                        itemCount: 5,
                                        ignoreGestures: true,
                                        itemSize:
                                            20, // Use itemSize to control the size of the stars
                                        itemBuilder: (context, _) => const Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                        ),
                                        onRatingUpdate: (rating) {
                                          print(rating);
                                        },
                                      ),
                                      const SizedBox(
                                          width:
                                              8), // Spacing between the rating bar and the text
                                      const Text(
                                        "(50 reviews)", // Additional text after the rating stars
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("56%"),
                                      Text("440"),
                                      Text("250"),
                                    ],
                                  ),
                                  Container(
                                    height: height * 0.05,
                                    width: width * 0.4,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Appcolors.grey),
                                      borderRadius: BorderRadius.circular(3),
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
                  );
                },
              );
            },
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 1,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => OrderSummary(),
                    ),
                  );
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
                  print("Continue Shopping button pressed");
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
      ),
    );
  }
}

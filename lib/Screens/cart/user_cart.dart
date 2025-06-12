import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Screens/OrderFlow/order_summary.dart';
import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/Screens/cart/delete_bottom_sheet.dart';
import 'package:bricksnmix/Screens/cart/empty_cart.dart';
import 'package:bricksnmix/Screens/cart/update_bottom_sheet.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/Screens/profile/edit_profile/editProfile.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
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
  final RatingController ratingController = Get.put(RatingController());
  Trendingproductscontroller trendingproductscontroller =
      Get.put(Trendingproductscontroller());
  final AccessController accessController = Get.find<AccessController>();

  void initializeControllers() {
    final currentCartList = cartController.cartList;

    if (quantityControllers.length != currentCartList.length) {
      quantityControllers.clear();
      buttonVisibility.clear();

      for (var i = 0; i < currentCartList.length; i++) {
        var quantity = currentCartList[i].quantity;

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
    Get.put(CartController());
    cartController.onInit();

    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    final ProductDetailsController productDetailsController =
        Get.find<ProductDetailsController>();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'My Cart',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            Obx(
              () => accessController.profileCompletionStatus.isTrue
                  ? const SizedBox()
                  : InkWell(
                      onTap: () {
                        Get.to(() => const EditProfileScreen());
                      },
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: Container(
                          height: 20,
                          width: 160,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.0),
                            border: Border.all(
                              width: 1,
                              color: Appcolors.red,
                              style: BorderStyle.solid,
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              "Complete Your Profile !",
                              style: TextStyle(
                                color: Appcolors.red,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
          ],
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
          child: Obx(
            () {
              final controller = Get.find<CartController>();

              if (controller.cartDataLoading.isTrue) {
                return const Center(child: CircularProgressIndicator());
              }
              initializeControllers();
              if (controller.cartList.isEmpty) {
                // controller.onInit();
                return const EmptyCart();
              } else {
                return ListView.separated(
                  itemBuilder: (context, index) {
                    var cartItem = controller.cartList[index];

                    return Container(
                      width: double.infinity,
                      height: height * 0.15,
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
                              width: width * 0.32,
                              child: cartItem.productImages != null &&
                                      Uri.tryParse(cartItem.productImages!)
                                              ?.isAbsolute ==
                                          false
                                  ? Image.network(
                                      '$SERVER_URL${cartItem.productImages}',
                                      height: 100,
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
                              width: width * 0.02,
                            ),
                            SizedBox(
                              height: double.infinity,
                              width: width * 0.40,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      productDetailsController
                                          .getSingleProduct(cartItem.productId);
                                      ratingController
                                          .getReviews(cartItem.productId);
                                      productDetailsController
                                          .getSimilarProduct(
                                              cartItem.productId);
                                      trendingproductscontroller
                                          .getAllProducts();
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
                                      cartItem.productName.length > 22
                                          ? '${cartItem.productName.substring(0, 22)}...'
                                          : cartItem.productName,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: height * 0.001,
                                  ),
                                  Text(
                                    " ₹ ${cartItem.totalPrice.toStringAsFixed(2)}",
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: height * 0.008),
                                  // FREE SHIPPING AND DELIVERY CHARGE SECTION
                                  Obx(() {
                                    int enteredQuantity = int.tryParse(
                                            quantityControllers[index].text) ??
                                        0;
                                    bool isFreeShipping = enteredQuantity >=
                                        cartItem.minOrderQuantity;

                                    double deliveryCharge = cartController
                                        .cartList[0].deliveryCharge;

                                    return Row(
                                      children: [
                                        Icon(
                                          isFreeShipping
                                              ? Icons.local_shipping
                                              : Icons.warning,
                                          color: isFreeShipping
                                              ? Appcolors.green
                                              : Appcolors.red,
                                          size: 13,
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          isFreeShipping
                                              ? "Free Shipping"
                                              : "Delivery Charges Applied \$${deliveryCharge.toStringAsFixed(2)}",
                                          style: TextStyle(
                                            fontSize: 8,
                                            fontWeight: FontWeight.bold,
                                            color: isFreeShipping
                                                ? Appcolors.green
                                                : Appcolors.red,
                                          ),
                                        ),
                                      ],
                                    );
                                  }),
                                  SizedBox(
                                    height: height * 0.01,
                                  ),
                                  SizedBox(
                                    height: height * 0.035,
                                    width: width * 0.20,
                                    child: GestureDetector(
                                      onTap: () {
                                        productDetailsController
                                            .getMinimumQuantity(
                                                cartItem.productId);
                                        showModalBottomSheet(
                                          context: context,
                                          isScrollControlled: true,
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.vertical(
                                              top: Radius.circular(16.0),
                                            ),
                                          ),
                                          builder: (BuildContext context) {
                                            return UpdateBottomSheet(
                                              dialogController:
                                                  TextEditingController(),
                                              onUpdate: (selectedQuantity) {
                                                setState(() {
                                                  quantityControllers[index]
                                                          .text =
                                                      selectedQuantity
                                                          .toString();
                                                  buttonVisibility[index] =
                                                      true;
                                                });
                                              },
                                              productId: cartItem.productId,
                                            );
                                          },
                                        );
                                      },
                                      child: TextField(
                                        controller: quantityControllers[index],
                                        decoration: InputDecoration(
                                          border: const OutlineInputBorder(),
                                          isDense: true,
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  vertical: 2.0),
                                          suffixIcon: IconButton(
                                            icon: const Icon(
                                                Icons.arrow_drop_down),
                                            onPressed: () {
                                              productDetailsController
                                                  .getMinimumQuantity(
                                                      cartItem.productId);
                                              showModalBottomSheet(
                                                context: context,
                                                isScrollControlled: true,
                                                shape:
                                                    const RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.vertical(
                                                    top: Radius.circular(16.0),
                                                  ),
                                                ),
                                                builder:
                                                    (BuildContext context) {
                                                  return UpdateBottomSheet(
                                                    dialogController:
                                                        TextEditingController(),
                                                    onUpdate:
                                                        (selectedQuantity) {
                                                      setState(() {
                                                        quantityControllers[
                                                                    index]
                                                                .text =
                                                            selectedQuantity
                                                                .toString();
                                                        buttonVisibility[
                                                            index] = true;
                                                      });
                                                    },
                                                    productId:
                                                        cartItem.productId,
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                        ),
                                        keyboardType: TextInputType.number,
                                        inputFormatters: [
                                          FilteringTextInputFormatter
                                              .digitsOnly,
                                        ],
                                        textAlign: TextAlign.center,
                                        onChanged: (value) {
                                          setState(() {
                                            buttonVisibility[index] = value
                                                    .isNotEmpty &&
                                                int.tryParse(value) != null &&
                                                int.parse(value) !=
                                                    cartItem.quantity;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: width * 0.09),
                            SizedBox(
                              height: double.infinity,
                              width: width * 0.035,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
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
                                      Icons.delete_outline,
                                      size: 20,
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
          ),
        ),
      ),
      // bottom
      bottomNavigationBar: Obx(
        () {
          final isUserLoggedIn =
              accessController.profileCompletionStatus.isTrue;

          final isCartEmpty = cartController.cartList.isEmpty;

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
                            if (isUserLoggedIn) {
                              Get.to(() => const OrderSummary());
                            } else {
                              Fluttertoast.showToast(
                                msg:
                                    "Please complete your profile before placing an order.",
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.CENTER,
                                backgroundColor: Colors.red,
                                textColor: Colors.white,
                              );
                              Future.delayed(const Duration(seconds: 2), () {
                                Get.to(() => const EditProfileScreen());
                              });
                            }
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

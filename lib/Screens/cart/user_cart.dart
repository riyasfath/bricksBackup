import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Screens/OrderFlow/order_summary.dart';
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
import 'package:intl/intl.dart';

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

  final NumberFormat currencyFormatter = NumberFormat("#,##0.00");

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
    cartController.onInit();

    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'My Cart'.tr,
              style: const TextStyle(fontWeight: FontWeight.w600),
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
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Obx(() {
            final controller = cartController;

            if (controller.cartDataLoading.isTrue) {
              return const Center(child: CircularProgressIndicator());
            }

            initializeControllers();

            if (controller.cartList.isEmpty) {
              return const EmptyCart();
            }

            return ListView.separated(
              itemCount: controller.cartList.length,
              separatorBuilder: (context, index) => const SizedBox(height: 20),
              itemBuilder: (context, index) {
                var cartItem = controller.cartList[index];
                int enteredQuantity =
                    int.tryParse(quantityControllers[index].text) ??
                        cartItem.quantity;
                double unitPrice = cartItem.pricePerItem;
                double totalPrice = unitPrice * enteredQuantity;

                return Container(
                  width: double.infinity,
                  height: height * 0.18,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Appcolors.grey),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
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
                                  errorBuilder: (context, error, stackTrace) =>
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
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InkWell(
                                onTap: () {
                                  productDetailsController
                                      .getSingleProduct(cartItem.productId);
                                  ratingController
                                      .getReviews(cartItem.productId);
                                  productDetailsController
                                      .getSimilarProduct(cartItem.productId);
                                  trendingproductscontroller.getAllProducts();
                                  Get.to(() => ProductDetailsPage(
                                      prodId: cartItem.productId));
                                },
                                child: Text(
                                  cartItem.productName,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "₹ ${currencyFormatter.format(totalPrice)}",
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              SizedBox(
                                height: height * 0.035,
                                width: width * 0.30,
                                child: TextField(
                                  controller: quantityControllers[index],
                                  decoration: InputDecoration(
                                    border: const OutlineInputBorder(),
                                    isDense: true,
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 2.0, horizontal: 2),
                                    suffixIcon: IconButton(
                                      icon: const Icon(Icons.arrow_drop_down),
                                      onPressed: () {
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
                                    ),
                                  ),
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  textAlign: TextAlign.center,
                                  onChanged: (value) {
                                    setState(() {});
                                  },
                                ),
                              ),
                              const SizedBox(height: 4),
                              Flexible(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "$enteredQuantity × ₹ ${currencyFormatter.format(unitPrice)} = ₹ ${currencyFormatter.format(totalPrice)}",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Appcolors.black,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 4),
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
                        )
                      ],
                    ),
                  ),
                );
              },
            );
          }),
        ),
      ),
      bottomNavigationBar: Obx(() {
        final isUserLoggedIn = accessController.profileCompletionStatus.isTrue;
        final cartList = cartController.cartList;

        if (cartList.isEmpty) return const SizedBox.shrink();

        double subtotal = 0;
        for (var item in cartList) {
          subtotal += item.quantity * item.pricePerItem;
        }

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Subtotal',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    "₹ ${currencyFormatter.format(subtotal)}",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Delivery Charges',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    "₹ ${currencyFormatter.format(cartController.totalDeliveryCharges)}",
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              const Divider(height: 12, thickness: 1),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total Payable',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Appcolors.forestGreen,
                    ),
                  ),
                  Text(
                    "₹ ${currencyFormatter.format(subtotal + cartController.totalDeliveryCharges)}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Appcolors.forestGreen,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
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
                  child: Text(
                    'Buy Now'.tr,
                    style: const TextStyle(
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
      }),
    );
  }
}

import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/Screens/auth/login.dart';
import 'package:bricksnmix/Screens/cart/user_cart.dart';

import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartLocationBar extends StatefulWidget {
  const CartLocationBar({super.key});

  @override
  State<CartLocationBar> createState() => _CartLocationBarState();
}

class _CartLocationBarState extends State<CartLocationBar> {
  final LoginController loginController = Get.put(LoginController());
  final List<String> items = ['Option 1', 'Option 2', 'Option 3', 'Option 4'];
  String? selectedValue;
  @override
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;
    return SizedBox(
      height: height * 0.05,
      width: width * width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: width * 0.5,
            child: Row(
              children: [
                const Icon(
                  Icons.location_on,
                  color: Appcolors.black,
                ),
                DropdownButton<String>(
                  value: selectedValue,
                  hint: const Text(
                    'Kerala,india',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Appcolors.black),
                  ),
                  items: items.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(item),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      selectedValue = newValue;
                    });
                  },
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              if (loginController.isLoggedIn.isTrue) {
                Get.to(() => const MyCart());
              } else {
                Get.to(() => const Login());
              }
            },
            child: const Padding(
              padding: EdgeInsets.only(right: 15.0),
              child: Icon(
                Icons.shopping_cart,
                color: Appcolors.black,
              ),
            ),
          )

          // Container(
          //   width: width * 0.12,
          //   alignment: Alignment.centerRight,
          //   child: GetBuilder(
          //     init: LoginController(),
          //     builder: (controller) {
          //       final CartController cartController =
          //           Get.find<CartController>();

          //       return Stack(
          //         children: [
          //           InkWell(
          //             onTap: () {
          //               if (controller.checkingIsLoggedIn.isTrue) {
          //                 // Get.to(() => const UserCart());
          //                 Get.to(() => const MyCart());
          //                 // if (cartController.cartList.isEmpty) {
          //                 //   Get.to(() => const EmptyCart());
          //                 // } else {
          //                 //   Get.to(() => const UserCart());
          //                 // }
          //               } else {
          //                 Get.to(() => const Login());
          //               }
          //             },
          //             child: const Icon(
          //               Icons.shopping_cart,
          //               color: Appcolors.black,
          //             ),
          //           ),
          //           Positioned(
          //             right: 0,
          //             top: 0,
          //             child: Obx(
          //               () {
          //                 if (cartController.cartList.isNotEmpty) {
          //                   return GestureDetector(
          //                     onTap: () {
          //                       if (controller.checkingIsLoggedIn.isTrue) {
          //                         Get.to(() => const MyCart());
          //                       } else {
          //                         Get.to(() => const Login());
          //                       }
          //                     },
          //                     child: Container(
          //                       padding: const EdgeInsets.all(4),
          //                       decoration: const BoxDecoration(
          //                         color: Appcolors.red,
          //                         shape: BoxShape.circle,
          //                       ),
          //                       child: Text(
          //                         cartController.cartList.length.toString(),
          //                         style: const TextStyle(
          //                           color: Appcolors.white,
          //                           fontSize: 12,
          //                           fontWeight: FontWeight.bold,
          //                         ),
          //                       ),
          //                     ),
          //                   );
          //                 } else {
          //                   return const SizedBox();
          //                 }
          //               },
          //             ),
          //           )
          //         ],
          //       );
          //     },
          //   ),
          // )
        ],
      ),
    );
  }
}

// import 'package:bricksnmix/Controller/CartController.dart';
// import 'package:bricksnmix/Controller/LoginController.dart';
// import 'package:bricksnmix/Screens/cart/empty_cart.dart';
// import 'package:bricksnmix/Screens/cart/user_cart.dart';
// import 'package:bricksnmix/Screens/login.dart';
// import 'package:bricksnmix/generated/appColors.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class AppbarWidgett extends StatefulWidget {
//   const AppbarWidgett({super.key});

//   @override
//   State<AppbarWidgett> createState() => _AppbarWidgettState();
// }

// class _AppbarWidgettState extends State<AppbarWidgett> {
//   final List<String> items = ['Option 1', 'Option 2', 'Option 3', 'Option 4'];
//   String? selectedValue;

//   @override
//   Widget build(BuildContext context) {
//     Get.lazyPut(() => CartController());
//     var screeenSize = MediaQuery.of(context).size;
//     var width = screeenSize.width;
//     return SizedBox(
//       width: double.infinity,
//       child: Row(
//         children: [
//           SizedBox(
//             width: width * 0.08,
//           ),
//           const CircleAvatar(
//             foregroundImage: AssetImage(
//               'assets/bricksnmixlogo.jpg',
//             ),
//           ),
//           SizedBox(
//             width: width * 0.10,
//           ),
//           const Icon(
//             Icons.location_on,
//             color: Appcolors.forestGreen,
//           ),
//           DropdownButton<String>(
//             value: selectedValue,
//             hint: const Text('Kerala,india'),
//             items: items.map((String item) {
//               return DropdownMenuItem<String>(
//                 value: item,
//                 child: Text(item),
//               );
//             }).toList(),
//             onChanged: (newValue) {
//               setState(() {
//                 selectedValue = newValue;
//               });
//             },
//           ),
//           SizedBox(
//             width: width * 0.10,
//           ),
//           IconButton(
//             onPressed: () {},
//             icon: const Icon(
//               Icons.search_rounded,
//               color: Appcolors.black,
//             ),
//           ),
//           SizedBox(
//             width: width * 0.03,
//           ),
//           GetBuilder(
//             init: LoginController(),
//             builder: (controller) {
//               final CartController cartController = Get.find<CartController>();

//               return InkWell(
//                 onTap: () {
//                   if (controller.checkingIsLoggedIn.isTrue) {
//                     if (cartController.cartList.isEmpty) {
//                       Get.to(() => const EmptyCart());
//                     } else {
//                       Get.to(() => const UserCart());
//                     }
//                   } else {
//                     Get.to(() => const Login());
//                   }
//                 },
//                 child: const Icon(
//                   Icons.shopping_cart,
//                   color: Appcolors.black,
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/Screens/cart/user_cart.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppbarWidgett extends StatefulWidget {
  const AppbarWidgett({super.key});

  @override
  State<AppbarWidgett> createState() => _AppbarWidgettState();
}

class _AppbarWidgettState extends State<AppbarWidgett> {
  final List<String> items = ['Option 1', 'Option 2', 'Option 3', 'Option 4'];
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => CartController());
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    return SizedBox(
      width: double.infinity,
      child: Row(
        children: [
          SizedBox(
            width: width * 0.08,
          ),
          const CircleAvatar(
            foregroundImage: AssetImage(
              'assets/bricksnmixlogo.jpg',
            ),
          ),
          SizedBox(
            width: width * 0.10,
          ),
          const Icon(
            Icons.location_on,
            color: Appcolors.forestGreen,
          ),
          DropdownButton<String>(
            value: selectedValue,
            hint: const Text('Kerala,india'),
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
          SizedBox(
            width: width * 0.10,
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.search_rounded,
              color: Appcolors.black,
            ),
          ),
          SizedBox(
            width: width * 0.03,
          ),
          GetBuilder(
            init: AccessController(),
            builder: (controller) {
              final CartController cartController = Get.find<CartController>();

              return Stack(
                children: [
                  InkWell(
                    onTap: () {
                      if (controller.checkingIsLoggedIn.isTrue) {
                        // Get.to(() => const UserCart());
                        Get.to(() => const MyCart());
                        // if (cartController.cartList.isEmpty) {
                        //   Get.to(() => const EmptyCart());
                        // } else {
                        //   Get.to(() => const UserCart());
                        // }
                      } else {
                        Get.to(() => const Login());
                      }
                    },
                    child: const Icon(
                      Icons.shopping_cart,
                      color: Appcolors.black,
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Obx(
                      () {
                        if (cartController.cartList.isNotEmpty) {
                          return GestureDetector(
                            onTap: () {
                              if (controller.checkingIsLoggedIn.isTrue) {
                                Get.to(() => const MyCart());
                              } else {
                                Get.to(() => const Login());
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Appcolors.red,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                cartController.cartList.length.toString(),
                                style: const TextStyle(
                                  color: Appcolors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        } else {
                          return const SizedBox();
                        }
                      },
                    ),
                  )
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

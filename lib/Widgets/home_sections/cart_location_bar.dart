import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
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
      child: Align(
        alignment: Alignment.bottomRight,
        child: InkWell(
          onTap: () {
            Get.to(() => const MyCart());
          },
          child: const Padding(
            padding: EdgeInsets.only(right: 15.0),
            child: Icon(
              Icons.shopping_cart,
              color: Appcolors.grey,
            ),
          ),
        ),
      ),
      // child: Row(
      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //   children: [
      //     SizedBox(
      //       width: width * 0.5,
      //       child: Row(
      //         children: [
      //           const Icon(
      //             Icons.location_on,
      //             color: Appcolors.black,
      //           ),
      //           DropdownButton<String>(
      //             value: selectedValue,
      //             hint: const Text(
      //               'Kerala,india',
      //               style: TextStyle(
      //                   fontWeight: FontWeight.bold, color: Appcolors.black),
      //             ),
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
      //         ],
      //       ),
      //     ),
      //     InkWell(
      //       onTap: () {
      //         Get.to(() => const MyCart());
      //       },
      //       child: const Padding(
      //         padding: EdgeInsets.only(right: 15.0),
      //         child: Icon(
      //           Icons.shopping_cart,
      //           color: Appcolors.black,
      //         ),
      //       ),
      //     )
      //   ],
      // ),
    );
  }
}

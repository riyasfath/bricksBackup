// import 'package:bricksnmix/Controller/LoginController.dart';
// import 'package:bricksnmix/generated/appColors.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// void showQuantityPopup(BuildContext context) {
//   Get.lazyPut(() => LoginController());

//   final LoginController loginController = Get.find<LoginController>();

//   showGeneralDialog(
//     context: context,
//     pageBuilder: (context, animation1, animation2) {
//       return Container();
//     },
//     transitionDuration: const Duration(milliseconds: 300),
//     transitionBuilder: (context, a1, a2, widget) {
//       return ScaleTransition(
//         scale: Tween<double>(begin: 0.5, end: 1.0).animate(a1),
//         child: FadeTransition(
//           opacity: Tween<double>(begin: 0.5, end: 1.0).animate(a1),
//           child: AlertDialog(
//             title: const Text(
//               "Enter Quantity",
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(5.0),
//             ),
//             content: TextField(
//               decoration: const InputDecoration(
//                 hintText: 'Enter Quantity',
//                 border: InputBorder.none, // No border
//               ),
//               keyboardType: TextInputType.number, // Optionally for numeric input
//               onChanged: (value) {
//                 // Handle input changes if needed
//               },
//             ),
//             actions: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Align to the start
//                 children: [
//                   Container(
//                     width: 100,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Appcolors.grey), // Add border
//                       borderRadius: BorderRadius.circular(5.0),
//                     ),
//                     child: TextButton(
//                       onPressed: () {
//                         Get.back();
//                       },
//                       child: const Text(
//                         "Cancel",
//                         style: TextStyle(
//                           fontSize: 15,
//                           color: Colors.black,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 8), // Add spacing between buttons
//                   Container(
//                     width: 100,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Appcolors.grey), // Add border
//                       borderRadius: BorderRadius.circular(5.0),
//                     ),
//                     child: TextButton(
//                       onPressed: () {
//                         // Apply action
//                         Get.back();
//                       },
//                       child: const Text(
//                         "Apply",
//                         style: TextStyle(
//                           fontSize: 15,
//                           color: Colors.black,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       );
//     },
//   );
// }


import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showQuantityPopup(BuildContext context) {
  Get.lazyPut(() => LoginController());

  final LoginController loginController = Get.find<LoginController>();

  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Enter Quantity",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                hintText: 'Enter Quantity',
                border: InputBorder.none, // No border
              ),
              keyboardType: TextInputType.number, // Optionally for numeric input
              onChanged: (value) {
                // Handle input changes if needed
              },
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Align to the start
              children: [
                Container(
                  width: 100,
                  decoration: BoxDecoration(
                    border: Border.all(color: Appcolors.grey), // Add border
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  child: TextButton(
                    onPressed: () {
                      Get.back();
                    },
                    child: const Text(
                      "Cancel",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8), // Add spacing between buttons
                Container(
                  width: 100,
                  decoration: BoxDecoration(
                    border: Border.all(color: Appcolors.grey), // Add border
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  child: TextButton(
                    onPressed: () {
                      // Apply action
                      Get.back();
                    },
                    child: const Text(
                      "Apply",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24), // Add space at the bottom if needed
          ],
        ),
      );
    },
  );
}

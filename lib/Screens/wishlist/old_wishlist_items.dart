import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/auth_controllers/LoginController.dart';
import 'package:bricksnmix/Custom_Widget/popups/wishlist_delete_popup.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WishlistItem extends StatelessWidget {
  String? productImages;
  String productName;
  double pricePerItem;
  int productId;
  int quantity;

  WishlistItem({
    super.key,
    required this.productImages,
    required this.productName,
    required this.pricePerItem,
    required this.productId,
    required this.quantity,
  });
  @override
  Widget build(BuildContext context) {
    final CartController cartController = Get.put(CartController());
    final LoginController loginController = Get.put(LoginController());
    String SERVER_URL = ApiConfig.baseUrl;

    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(color: Appcolors.black),
                ),
                child: Uri.tryParse(productImages!)?.isAbsolute == false
                    ? Image.network(
                        '$SERVER_URL$productImages',
                        height: 30,
                        width: 30,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            Image.asset(
                          Assets.noImageAvailable,
                          height: 30,
                          width: 30,
                          fit: BoxFit.fill,
                        ),
                      )
                    : Image.asset(
                        Assets.noImageAvailable,
                        height: 30,
                        width: 30,
                        fit: BoxFit.fill,
                      ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: 50,
                  width: 50,
                  child: TextField(
                    readOnly: true,
                    decoration: InputDecoration(
                      hintText: productName,
                      hintStyle: const TextStyle(
                          fontWeight: FontWeight.bold, color: Appcolors.black),
                      contentPadding: const EdgeInsets.all(8.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(color: Appcolors.black),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(color: Appcolors.black),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(
                          color: Appcolors.forestGreen,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: SizedBox(
                  width: 50,
                  height: 50,
                  child: TextField(
                    readOnly: true,
                    decoration: InputDecoration(
                      hintText: 'Offer',
                      hintStyle: const TextStyle(
                          fontWeight: FontWeight.bold, color: Appcolors.black),
                      contentPadding: const EdgeInsets.all(8.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(color: Appcolors.black),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(color: Appcolors.black),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(
                          color: Appcolors.forestGreen,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: SizedBox(
                  width: 50,
                  height: 50,
                  child: TextField(
                    readOnly: true,
                    decoration: InputDecoration(
                      hintText: pricePerItem.toString(),
                      hintStyle: const TextStyle(
                          fontWeight: FontWeight.bold, color: Appcolors.black),
                      contentPadding: const EdgeInsets.all(8.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(color: Appcolors.black),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(color: Appcolors.black),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(
                          color: Appcolors.forestGreen,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Add and Delete Buttons
              GestureDetector(
                onTap: () {
                  cartController.addToCart(productId, quantity);
                },
                child: Container(
                  width: 55,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Appcolors.forestGreen,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: const Center(
                    child: Text(
                      'ADD',
                      style: TextStyle(
                        color: Appcolors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                width: 8,
              ),
              GestureDetector(
                onTap: () {
                  showDeleteWishlistDialog(context, productId);
                },
                child: Container(
                  width: 55,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(color: Appcolors.grey),
                  ),
                  child: const Center(
                    child: Text(
                      'Delete',
                      style: TextStyle(
                        color: Appcolors.grey,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
//   @override
//   Widget build(BuildContext context) {
//     final CartController cartController = Get.put(CartController());
//     final LoginController loginController = Get.put(LoginController());
//     String SERVER_URL = ApiConfig.baseUrl;
//     return Padding(
//       padding: const EdgeInsets.all(10.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           Container(
//             width: 50,
//             height: 50,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8.0),
//               border: Border.all(color: Appcolors.black),
//             ),
//             child: Uri.tryParse(productImages!)?.isAbsolute == true
//                 ? Image.network(
//                     '$SERVER_URL$productImages',
//                     height: 50,
//                     width: 50,
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) => Image.asset(
//                       Assets.noImageAvailable,
//                       height: 50,
//                       width: 50,
//                       fit: BoxFit.fill,
//                     ),
//                   )
//                 : Image.asset(
//                     Assets.noImageAvailable,
//                     height: 50,
//                     width: 50,
//                     fit: BoxFit.fill,
//                   ),
//           ),

//           const SizedBox(width: 10),
//           SizedBox(
//             width: 50,
//             height: 50,
//             child: TextField(
//               readOnly: true,
//               decoration: InputDecoration(
//                 hintText: productName,
//                 contentPadding: const EdgeInsets.all(8.0),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: const BorderSide(color: Appcolors.black),
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: const BorderSide(color: Appcolors.black),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: const BorderSide(
//                     color: Appcolors.forestGreen,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           SizedBox(
//             width: 50,
//             height: 50,
//             child: TextField(
//               readOnly: true,
//               decoration: InputDecoration(
//                 hintText: pricePerItem.toString(),
//                 contentPadding: const EdgeInsets.all(8.0),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: const BorderSide(color: Appcolors.black),
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: const BorderSide(color: Appcolors.black),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: const BorderSide(
//                     color: Appcolors.forestGreen,
//                   ), // Black border when focused
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           // Price
//           SizedBox(
//             width: 50,
//             height: 50,
//             child: TextField(
//               readOnly: true,
//               decoration: InputDecoration(
//                 hintText: pricePerItem.toString(),
//                 contentPadding: const EdgeInsets.all(8.0),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: const BorderSide(color: Appcolors.black),
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: const BorderSide(color: Appcolors.black),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: const BorderSide(
//                     color: Appcolors.forestGreen,
//                   ), // Black border when focused
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           GestureDetector(
//             onTap: () {
//               cartController.addToCart(productId, quantity);
//             },
//             child: Container(
//               width: 55,
//               height: 50,
//               decoration: BoxDecoration(
//                 color: Appcolors.forestGreen,
//                 borderRadius: BorderRadius.circular(8.0),
//               ),
//               child: const Center(
//                 child: Text(
//                   'ADD',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 14,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           GestureDetector(
//             onTap: () {
//               showDeleteWishlistDialog(context, productId);
//             },
//             child: Container(
//               width: 55,
//               height: 50,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(8.0),
//                 border: Border.all(color: Appcolors.grey),
//               ),
//               child: const Center(
//                 child: Text(
//                   'Delete',
//                   style: TextStyle(
//                     color: Appcolors.grey,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 14,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

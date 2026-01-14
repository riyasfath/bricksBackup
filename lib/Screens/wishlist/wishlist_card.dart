// import 'package:bricksnmix/Controller/CartController.dart';
// import 'package:bricksnmix/Controller/ProductDetailsController.dart';
// import 'package:bricksnmix/Controller/RatingController.dart';
// import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
// import 'package:bricksnmix/Custom_Widget/popups/wishlist_delete_popup.dart';
// import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
// import 'package:bricksnmix/generated/appColors.dart';
// import 'package:bricksnmix/generated/assets.dart';
// import 'package:bricksnmix/utils/config.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class WishlistCard extends StatefulWidget {
//   final int index;
//   String? productImages;
//   String productName;
//   String productDescription;
//   double pricePerItem;
//   int productId;
//   int quantity;
//   double offerPercent;

//   WishlistCard({
//     super.key,
//     required this.index,
//     required this.productImages,
//     required this.productName,
//     required this.productDescription,
//     required this.pricePerItem,
//     required this.productId,
//     required this.quantity,
//     required this.offerPercent,
//   });

//   @override
//   State<WishlistCard> createState() => _WishlistCardState();
// }

// class _WishlistCardState extends State<WishlistCard> {
//   @override
//   Widget build(BuildContext context) {
//     final ProductDetailsController productDetailsController =
//         Get.put(ProductDetailsController());
//     final RatingController ratingController = Get.put(RatingController());
//     final CartController cartController = Get.put(CartController());
//     Trendingproductscontroller trendingproductscontroller =
//         Get.put(Trendingproductscontroller());
//     String SERVER_URL = ApiConfig.baseUrl;
//     var screenSize = MediaQuery.of(context).size;
//     var width = screenSize.width;
//     var height = screenSize.height;

//     return Padding(
//       padding: const EdgeInsets.all(4.0),
//       child: GestureDetector(
//         onTap: () {
//           productDetailsController.getSingleProduct(widget.productId);
//           ratingController.getReviews(widget.productId);
//           productDetailsController.getSimilarProduct(widget.productId);
//           trendingproductscontroller.getAllProducts();
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => ProductDetailsPage(
//                 prodId: widget.productId,
//               ),
//             ),
//           );
//         },
//         child: Container(
//           padding: const EdgeInsets.all(9.0),
//           height: height * 0.09,
//           width: width,
//           decoration: BoxDecoration(
//             border: Border.all(color: Appcolors.buttonDisableColor),
//             color: widget.index % 2 == 0
//                 ? Appcolors.buttonDisableColor
//                 : Appcolors.pureWhite,
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               // Image ---
//               Container(
//                 height: height * 0.06,
//                 width: width * 0.20,
//                 decoration: BoxDecoration(
//                   boxShadow: const [
//                     BoxShadow(
//                       offset: Offset(4, 4),
//                       blurRadius: 8,
//                       spreadRadius: 4,
//                       color: Color.fromRGBO(0, 0, 0, 0.16),
//                     )
//                   ],
//                   color: Appcolors.pureWhite,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: widget.productImages != null
//                     ? Image.network(
//                         '$SERVER_URL${widget.productImages}',
//                         height: 30,
//                         width: 30,
//                         fit: BoxFit.contain,
//                         errorBuilder: (context, error, stackTrace) =>
//                             Image.asset(
//                           Assets.noImageAvailable,
//                           height: 30,
//                           width: 30,
//                           fit: BoxFit.fill,
//                         ),
//                       )
//                     : Image.asset(
//                         Assets.noImageAvailable,
//                         height: 30,
//                         width: 30,
//                         fit: BoxFit.fill,
//                       ),
//               ),
//               // image end
//               SizedBox(width: width * 0.020),
//               // Description ---
//               SizedBox(
//                 height: height * 0.1,
//                 width: width * 0.42,
//                 child: Column(
//                   // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       widget.productName.length > 9
//                           ? '${widget.productName.substring(0, 9)}..'
//                           : widget.productName,
//                       style: const TextStyle(
//                         color: Appcolors.black,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       widget.productDescription.length > 9
//                           ? "${widget.productDescription.substring(0, 9)}.."
//                           : widget.productDescription,
//                       style: const TextStyle(
//                         fontSize: 10,
//                       ),
//                     ),
//                     // const Text(
//                     //   "Quantity",
//                     //   style: TextStyle(
//                     //     fontSize: 11,
//                     //     fontWeight: FontWeight.bold,
//                     //   ),
//                     // ),
//                     // const SizedBox(
//                     //   height: 3,
//                     // ),
//                     Row(
//                       // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         // Container(
//                         //   padding: const EdgeInsets.symmetric(
//                         //       horizontal: 4, vertical: 2),
//                         //   decoration: BoxDecoration(
//                         //     color: widget.index % 2 == 0
//                         //         ? Appcolors.pureWhite
//                         //         : Appcolors.buttonDisableColor,
//                         //     borderRadius: BorderRadius.circular(4),
//                         //     border:
//                         //         Border.all(color: Appcolors.buttonDisableColor),
//                         //   ),
//                         //   constraints: BoxConstraints(
//                         //     maxHeight: height * 0.03,
//                         //     maxWidth: width * 0.15,
//                         //   ),
//                         //   child: Center(
//                         //     child: Row(
//                         //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         //       children: [
//                         //         GestureDetector(
//                         //           onTap: () {
//                         //             setState(() {
//                         //               if (widget.quantity > 1) {
//                         //                 widget
//                         //                     .quantity--; // Decrease the quantity, ensure it doesn't go below 1
//                         //               }
//                         //             });
//                         //           },
//                         //           child: const Icon(
//                         //             Icons.remove,
//                         //             size: 12, // Smaller size
//                         //             color: Appcolors.black,
//                         //           ),
//                         //         ),
//                         //         Text(
//                         //           "${widget.quantity}",
//                         //           style: const TextStyle(
//                         //             color: Appcolors.black,
//                         //             fontWeight: FontWeight.bold,
//                         //             fontSize: 10, // Adjusted size to fit better
//                         //           ),
//                         //         ),
//                         //         GestureDetector(
//                         //           onTap: () {
//                         //             setState(() {
//                         //               widget.quantity++; // Increase the quantity
//                         //             });
//                         //           },
//                         //           child: const Icon(
//                         //             Icons.add,
//                         //             size: 12, // Smaller size
//                         //             color: Appcolors.black,
//                         //           ),
//                         //         ),
//                         //       ],
//                         //     ),
//                         //   ),
//                         // ),
//                         Text(
//                           "₹ ${widget.pricePerItem.toStringAsFixed(1)}",
//                           style: const TextStyle(
//                             fontSize: 10,
//                             color: Appcolors.black,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(
//                           width: 8,
//                         ),
//                         Text(
//                           "-${widget.offerPercent}%",
//                           style: const TextStyle(
//                             fontSize: 10,
//                             color: Appcolors.red,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     )
//                   ],
//                 ),
//               ),

//               SizedBox(
//                 width: width * 0.18,
//                 height: height * height,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     InkWell(
//                       onTap: () {
//                         showDeleteWishlistDialog(context, widget.productId);
//                       },
//                       child: const Icon(
//                         Icons.delete,
//                         size: 20,
//                       ),
//                     ),
//                     InkWell(
//                       onTap: () {
//                         cartController.addToCart(
//                           widget.productId,
//                           widget.quantity,
//                         );
//                       },
//                       child: Container(
//                         height: height * 0.022,
//                         width: width * 0.22,
//                         decoration: BoxDecoration(
//                           border:
//                               Border.all(color: Appcolors.buttonDisableColor),
//                           color: Appcolors.forestGreen,
//                           borderRadius: BorderRadius.circular(4),
//                         ),
//                         child: Center(
//                           child: Text(
//                             "Add to Cart".tr,
//                             style: TextStyle(
//                               fontSize: 8,
//                               color: Appcolors.pureWhite,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Custom_Widget/popups/wishlist_delete_popup.dart';
import 'package:bricksnmix/Screens/product_details/product_details_page.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WishlistCard extends StatefulWidget {
  final int index;
  String? productImages;
  String productName;
  String productDescription;
  double pricePerItem;
  int productId;
  int quantity;
  double offerPercent;

  WishlistCard({
    super.key,
    required this.index,
    required this.productImages,
    required this.productName,
    required this.productDescription,
    required this.pricePerItem,
    required this.productId,
    required this.quantity,
    required this.offerPercent,
  });

  @override
  State<WishlistCard> createState() => _WishlistCardState();
}

class _WishlistCardState extends State<WishlistCard> {
  @override
  Widget build(BuildContext context) {
    final ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    final RatingController ratingController = Get.put(RatingController());
    final CartController cartController = Get.put(CartController());
    Trendingproductscontroller trendingproductscontroller =
        Get.put(Trendingproductscontroller());
    String SERVER_URL = ApiConfig.baseUrl;
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: GestureDetector(
        onTap: () {
          productDetailsController.getSingleProduct(widget.productId);
          ratingController.getReviews(widget.productId);
          productDetailsController.getSimilarProduct(widget.productId);
          trendingproductscontroller.getAllProducts();
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductDetailsPage(
                prodId: widget.productId,
              ),
            ),
          );
        },
        child: Container(
          // ✅ INCREASED CARD HEIGHT
          padding: const EdgeInsets.all(12.0), // ✅ More padding
          height: height * 0.12, // ✅ INCREASED: 0.09 → 0.12 (33% bigger)
          width: width,
          decoration: BoxDecoration(
            border: Border.all(color: Appcolors.buttonDisableColor),
            color: widget.index % 2 == 0
                ? Appcolors.buttonDisableColor
                : Appcolors.pureWhite,
            borderRadius: BorderRadius.circular(12), // ✅ Slightly larger radius
          ),
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            // Image ---
            Container(
              height: height * 0.08, // ✅ INCREASED image size
              width: width * 0.22, // ✅ Slightly wider
              decoration: BoxDecoration(
                boxShadow: const [
                  BoxShadow(
                    offset: Offset(4, 4),
                    blurRadius: 8,
                    spreadRadius: 4,
                    color: Color.fromRGBO(0, 0, 0, 0.16),
                  )
                ],
                color: Appcolors.pureWhite,
                borderRadius: BorderRadius.circular(12),
              ),
              child: widget.productImages != null
                  ? Image.network(
                      '$SERVER_URL${widget.productImages}',
                      fit: BoxFit.cover, // ✅ Better fit
                      errorBuilder: (context, error, stackTrace) => Image.asset(
                        Assets.noImageAvailable,
                        fit: BoxFit.cover,
                      ),
                    )
                  : Image.asset(
                      Assets.noImageAvailable,
                      fit: BoxFit.cover,
                    ),
            ),
            // image end
            SizedBox(width: width * 0.025),

            // Description ---
            Expanded(
              // ✅ RESPONSIVE: Takes remaining space
              child: SizedBox(
                height: height * 0.10,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment:
                      MainAxisAlignment.spaceEvenly, // ✅ Better spacing
                  children: [
                    Text(
                      widget.productName.length > 12 // ✅ Longer text allowed
                          ? '${widget.productName.substring(0, 12)}..'
                          : widget.productName,
                      style: const TextStyle(
                        color: Appcolors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 14, // ✅ Larger font
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      widget.productDescription.length > 12
                          ? "${widget.productDescription.substring(0, 12)}.."
                          : widget.productDescription,
                      style: const TextStyle(
                        fontSize: 11, // ✅ Slightly larger
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "₹ ${widget.pricePerItem.toStringAsFixed(1)}",
                          style: const TextStyle(
                            fontSize: 12, // ✅ Larger
                            color: Appcolors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 1),
                          decoration: BoxDecoration(
                            color: Appcolors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            "-${widget.offerPercent.toStringAsFixed(0)}%",
                            style: const TextStyle(
                              fontSize: 10,
                              color: Appcolors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // ✅ FIXED Right side - RESPONSIVE + BIGGER BUTTON
            SizedBox(
              width: width * 0.22, // ✅ Fixed width
              height: height * 0.085, // ✅ FIXED: was height * height ❌
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap: () {
                      showDeleteWishlistDialog(context, widget.productId);
                    },
                    child: const Icon(
                      Icons.delete,
                      size: 20,
                    ),
                  ),
                  const SizedBox(height: 6), // ✅ Perfect spacing
                  InkWell(
                    onTap: () {
                      cartController.addToCart(
                        widget.productId,
                        widget.quantity,
                      );
                    },
                    child: Container(
                      height: height * 0.032, // ✅ Bigger but fits perfectly
                      width: width * 0.22, // ✅ Perfect width
                      decoration: BoxDecoration(
                        border: Border.all(color: Appcolors.buttonDisableColor),
                        color: Appcolors.forestGreen,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Center(
                        child: Text(
                          "Add to Cart", // ✅ Keep full text
                          style: TextStyle(
                            fontSize: 9,
                            color: Appcolors.pureWhite,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

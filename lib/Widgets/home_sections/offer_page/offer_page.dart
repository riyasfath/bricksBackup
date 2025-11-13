import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/Controller/home_controller/OfferProductController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';
import 'package:get/get.dart';

class OfferProductPage extends StatefulWidget {
  final int index;
  const OfferProductPage({
    super.key,
    required this.index,
  });

  @override
  State<OfferProductPage> createState() => _OfferProductPageState();
}

class _OfferProductPageState extends State<OfferProductPage> {
  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    final OfferProductController offerProductController =
        Get.put(OfferProductController());
    final ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());

    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Container(
        height: MediaQuery.of(context).size.width / 1.50,
        width: width * 0.45,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Appcolors.black.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 4,
              offset: const Offset(1, 3),
            ),
          ],
          color: Appcolors.pureWhite,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Appcolors.shadowGrey),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ClipPath(
                    clipper: WavyCircleClipper(32),
                    child: Container(
                      width: 30,
                      height: 30,
                      color: Appcolors.red,
                      child: Center(
                        child: Text(
                          offerProductController.productList[widget.index]
                              .specialDiscountPercentage
                              .toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 8,
                            color: Appcolors.pureWhite,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // IconButton(
                  //   icon: Icon(
                  //     offerProductController
                  //             .productList[widget.index].isWishlisted
                  //         ? Icons.favorite
                  //         : Icons.favorite_border,
                  //     color: offerProductController
                  //             .productList[widget.index].isWishlisted
                  //         ? Appcolors.red
                  //         : Appcolors.black,
                  //   ),
                  //   onPressed: () {
                  //     setState(() {
                  //       if (offerProductController
                  //           .productList[widget.index].isWishlisted) {
                  //         productDetailsController.deleteFromWishlist(
                  //             offerProductController
                  //                 .productList[widget.index].id);
                  //       } else {
                  //         productDetailsController.addToWishlist(
                  //             offerProductController
                  //                 .productList[widget.index].id);
                  //       }
                  //       offerProductController
                  //               .productList[widget.index].isWishlisted =
                  //           !offerProductController
                  //               .productList[widget.index].isWishlisted;
                  //       productDetailsController.productList.refresh();
                  //     });
                  //   },
                  // ),
                ],
              ),
              Expanded(
                child: Center(
                  child: SizedBox(
                    // height: 70,
                    height: 130,
                    width: 90,
                    child: offerProductController.productList[widget.index]
                                .productImages.isNotEmpty &&
                            offerProductController.productList[widget.index]
                                .productImages[0].imageUrl.isNotEmpty
                        ? Image.network(
                            '$SERVER_URL${offerProductController.productList[widget.index].productImages[0].imageUrl}',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Image.asset(Assets.noImageAvailable),
                          )
                        : Image.asset(Assets.noImageAvailable),
                  ),
                ),
              ),
              SizedBox(height: height * 0.005),
              Text(
                offerProductController.productList[widget.index].name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              SizedBox(height: height * 0.005),
              Text(
                offerProductController.productList[widget.index].description,
                style: const TextStyle(
                  fontSize: 10,
                  color: Appcolors.grey,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              SizedBox(height: height * 0.005),
              Row(
                children: [
                  Text(
                    "\$ ${offerProductController.productList[widget.index].price}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                  SizedBox(width: width * 0.05),
                  const Expanded(
                    child: Row(
                      children: [
                        // RatingBar.builder(
                        //   initialRating: offerProductController
                        //       .productList[widget.index].productRating,
                        //   minRating: 1,
                        //   direction: Axis.horizontal,
                        //   allowHalfRating: true,
                        //   itemCount: 5,
                        //   ignoreGestures: true,
                        //   itemSize: 9,
                        //   itemBuilder: (context, _) => const Icon(
                        //     Icons.star,
                        //     color: Appcolors.forestGreen,
                        //   ),
                        //   onRatingUpdate: (rating) {},
                        // ),
                        // SizedBox(width: width * 0.04),
                        // Text(
                        //   offerProductController
                        //       .productList[widget.index].productRating
                        //       .toString(),
                        //   style: const TextStyle(
                        //     fontWeight: FontWeight.bold,
                        //     fontSize: 10,
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.005),
              // InkWell(
              //   onTap: () {
              //     productDetailsController.getMinimumQuantity(
              //       offerProductController.productList[widget.index].id,
              //     );

              //     showAddToCartFromHomeBottomSheet(
              //       context,
              //       offerProductController
              //           .productList[widget.index].productImages[0].imageUrl,
              //       offerProductController.productList[widget.index].name,
              //       offerProductController.productList[widget.index].price,
              //       offerProductController.productList[widget.index].id,
              //       offerProductController
              //           .productList[widget.index].minOrderQuantity,
              //       offerProductController
              //           .productList[widget.index].productRating
              //           .toString(),
              //     );
              //   },
              //   child: Container(
              //     height: height * 0.04,
              //     width: width * width,
              //     decoration: BoxDecoration(
              //       color: Appcolors.forestGreen,
              //       borderRadius: BorderRadius.circular(5),
              //     ),
              //     child: const Center(
              //       child: Text(
              //         "Add to Cart",
              //         style: TextStyle(
              //           color: Appcolors.pureWhite,
              //           fontWeight: FontWeight.bold,
              //           fontSize: 12,
              //         ),
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class SingleProductTile extends StatelessWidget {
  const SingleProductTile({super.key});

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    return Container(
      height: height * 0.2,
      width: width * width,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Appcolors.black.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(1, 5),
          ),
        ],
        color: Appcolors.pureWhite,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Appcolors.shadowGrey),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Center(
              child: Image.asset(
                Assets.singleProductDummy,
                height: 120,
                width: 90,
              ),
            ),
            SizedBox(
              height: height * height,
              width: width * 0.45,
              // color: Colors.red,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Cement Bags",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(
                    height: height * 0.005,
                  ),
                  const Text(
                    "This is the ",
                    style: TextStyle(
                      fontSize: 12,
                      color: Appcolors.grey,
                    ),
                  ),
                  SizedBox(
                    height: height * 0.005,
                  ),
                  Row(
                    children: [
                      const Text(
                        "2.50",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(
                        width: width * 0.065,
                      ),
                      RatingBar.builder(
                        initialRating: 2,
                        minRating: 1,
                        direction: Axis.horizontal,
                        allowHalfRating: true,
                        itemCount: 5,
                        ignoreGestures: true,
                        itemSize: 14,
                        itemBuilder: (context, _) => const Icon(
                          Icons.star,
                          color: Appcolors.forestGreen,
                        ),
                        onRatingUpdate: (rating) {},
                      ),
                      SizedBox(
                        width: width * 0.015,
                      ),
                      const Text(
                        "4.9",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: height * 0.02,
                  ),
                  InkWell(
                    onTap: () {
                      print("add to cart button pressed");
                    },
                    child: Container(
                      height: height * 0.05,
                      width: width * width,
                      decoration: BoxDecoration(
                        color: Appcolors.forestGreen,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Center(
                        child: Text(
                          "Add to Cart",
                          style: TextStyle(
                            color: Appcolors.pureWhite,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              width: width * 0.02,
            ),
            SizedBox(
              height: height * 1,
              width: 70,
              child: Image.asset(
                Assets.christmasOfferPoster,
                height: height * 1,
                width: 70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

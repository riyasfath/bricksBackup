import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class OldSingleProductTile extends StatelessWidget {
  const OldSingleProductTile({super.key});

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Container(
        height: height * 0.02,
        width: width * 0.05,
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
          padding: const EdgeInsets.only(left: 8.0, right: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  Assets.singleProductDummy,
                  height: 120,
                ),
              ),
              SizedBox(
                height: height * 0.01,
              ),
              const Text(
                "Cement Bags",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              SizedBox(
                height: height * 0.005,
              ),
              const Text(
                "This is the description of the text that..",
                style: TextStyle(
                  fontSize: 12,
                  color: Appcolors.grey,
                ),
              ),
              SizedBox(
                height: height * 0.01,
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
                height: height * 0.01,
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
      ),
    );
  }
}

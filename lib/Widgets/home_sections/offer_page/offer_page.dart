import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class OfferProductPage extends StatelessWidget {
  const OfferProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Container(
        height: height * 0.28,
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
                      width: 22,
                      height: 22,
                      color: Appcolors.red,
                      child: const Center(
                        child: Text(
                          "-50%",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 6,
                            color: Appcolors.pureWhite,
                          ),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: const Icon(
                      Icons.favorite,
                      color: Appcolors.red,
                      size: 18,
                    ),
                  ),
                ],
              ),
              Center(
                child: Image.asset(
                  Assets.singleProductDummy,
                  height: 70,
                  fit: BoxFit.contain,
                ),
              ),
              const Text(
                "Cement Bags",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              const SizedBox(height: 4),
              const Text(
                "This is the best product ",
                style: TextStyle(
                  fontSize: 10,
                  color: Appcolors.grey,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Text(
                    "\$2.50",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Row(
                      children: [
                        RatingBar.builder(
                          initialRating: 2,
                          minRating: 1,
                          direction: Axis.horizontal,
                          allowHalfRating: true,
                          itemCount: 5,
                          ignoreGestures: true,
                          itemSize: 9,
                          itemBuilder: (context, _) => const Icon(
                            Icons.star,
                            color: Appcolors.forestGreen,
                          ),
                          onRatingUpdate: (rating) {},
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          "4.9",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              InkWell(
                onTap: () {},
                child: Container(
                  height: height * 0.04,
                  width: width * 0.3,
                  decoration: BoxDecoration(
                    color: Appcolors.forestGreen,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Center(
                    child: Text(
                      "Add to Cart",
                      style: TextStyle(
                        color: Appcolors.pureWhite,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

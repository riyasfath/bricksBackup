import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';

class WishlistCard extends StatelessWidget {
  final int index;
  const WishlistCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Container(
        padding: const EdgeInsets.all(10.0),
        height: height * 0.12,
        width: width * width,
        decoration: BoxDecoration(
          border: Border.all(color: Appcolors.buttonDisableColor),
          color: index % 2 == 0
              ? Appcolors.buttonDisableColor
              : Appcolors.pureWhite,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // image ---
            Container(
              height: height * height,
              width: width * 0.25,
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
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.asset(Assets.singleProductDummy),
            ),
            // image end ---
            SizedBox(
              width: width * 0.025,
            ),

            // Description ----
            SizedBox(
              height: height * height,
              width: width * 0.42,
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Cement Bags",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "This is the product description for product",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text("quantity"),
                      Text(
                        "1.50",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "-30%",
                        style: TextStyle(
                          color: Appcolors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            // end description ---
            // delete and cart button ---
            SizedBox(
              width: width * 0.16,
              height: height * height,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      print("button pressed");
                    },
                    child: const Icon(
                      Icons.delete,
                      size: 25,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      print("add to cart button pressed");
                    },
                    child: Container(
                      height: height * 0.025,
                      width: width * width,
                      decoration: BoxDecoration(
                        border: Border.all(color: Appcolors.buttonDisableColor),
                        color: Appcolors.forestGreen,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Center(
                        child: Text(
                          "Add to Cart",
                          style: TextStyle(
                            fontSize: 8,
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
            // delete and cart button ends ---
          ],
        ),
      ),
    );
  }
}

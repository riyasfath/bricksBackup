import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';

class SingleSponsorProductTile extends StatelessWidget {
  final int index;
  const SingleSponsorProductTile({
    super.key,
    required this.index,
  });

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
        gradient: const LinearGradient(
          colors: [
            Appcolors.black,
            Appcolors.forestGreen,
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Appcolors.shadowGrey),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 12,
              top: 8,
              right: 8,
              bottom: 8,
            ),
            child: SizedBox(
              height: height * height,
              width: width * 0.45,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Cement Bags",
                    style: TextStyle(
                      color: Appcolors.pureWhite,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const Text(
                    "ABC Cement",
                    style: TextStyle(
                      color: Appcolors.pureWhite,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(
                    height: height * 0.02,
                  ),
                  const Text(
                    "Starting From",
                    style: TextStyle(
                      color: Appcolors.pureWhite,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const Text(
                    "1.50",
                    style: TextStyle(
                      color: Appcolors.pureWhite,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            width: width * 0.4,
            height: height * height,
            child: Image.asset(
              Assets.sampleImageSteel,
            ),
          ),
        ],
      ),
    );
  }
}

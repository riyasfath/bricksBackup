import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';

class NearestSupplierLocation extends StatelessWidget {
  const NearestSupplierLocation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;
    return SizedBox(
      width: double.infinity,
      child: MediaQuery.removePadding(
        context: context,
        removeBottom: false,
        removeLeft: false,
        removeRight: false,
        removeTop: false,
        child: SizedBox(
          width: double.infinity,
          height: ResponsiveInfo.isMobile(context) ? 80 : 100,
          child: SizedBox(
            width: 90,
            height: 90,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: ResponsiveInfo.isMobile(context) ? 80 : 80,
                  height: ResponsiveInfo.isMobile(context) ? 80 : 80,
                  child: Center(
                    child: Image.asset(
                      Assets.nearestSuppliersTestImg,
                      width: ResponsiveInfo.isMobile(context) ? 50 : 60,
                      height: ResponsiveInfo.isMobile(context) ? 50 : 60,
                    ),
                  ),
                ),
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Sajidh",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Appcolors.black,
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 15,
                          color: Appcolors.textGrey,
                        ),
                        Text(
                          "Palakkad",
                          style: TextStyle(
                            fontSize: 14,
                            color: Appcolors.textGrey,
                          ),
                        ),
                      ],
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

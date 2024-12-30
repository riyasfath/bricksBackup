import 'package:bricksnmix/Screens/nearest_suppliers/1_nearest_suppliers_details.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';

class NearestSuppliers extends StatelessWidget {
  const NearestSuppliers({super.key});

  @override
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;
    return SizedBox(
      width: double.infinity,
      // height: MediaQuery.of(context).size.width / 2.1,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Nearest Suppliers",
            maxLines: 1,
            style: TextStyle(
              color: Appcolors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          MediaQuery.removePadding(
            context: context,
            removeBottom: false,
            removeLeft: false,
            removeRight: false,
            removeTop: false,
            child: SizedBox(
              width: double.infinity,
              height: ResponsiveInfo.isMobile(context) ? 80 : 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: List.generate(
                  10,
                  (i) => InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const NearestSuppliersDetailsPage(),
                        ),
                      );
                    },
                    child: SizedBox(
                      width: 80,
                      height: 80,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: ResponsiveInfo.isMobile(context) ? 50 : 70,
                            height: ResponsiveInfo.isMobile(context) ? 50 : 70,
                            child: Center(
                              child: Image.asset(
                                Assets.nearestSuppliersTestImg,
                                width:
                                    ResponsiveInfo.isMobile(context) ? 50 : 60,
                                height:
                                    ResponsiveInfo.isMobile(context) ? 50 : 60,
                              ),
                            ),
                          ),
                          Text(
                            "A&J Goods",
                            maxLines: 2,
                            style: TextStyle(
                              fontSize:
                                  ResponsiveInfo.isMobile(context) ? 10 : 13,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'dart:io';

import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class TrendingBrandSection extends StatelessWidget {
  final List<dynamic> productList;
  const TrendingBrandSection({super.key, required this.productList});

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = dotenv.env['SERVER_URL']!;
    return SizedBox(
      width: double.infinity,
      //height: MediaQuery.of(context).size.width / 2.1,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 8 : 12),
            child: Text(
              "Trending Brands",
              maxLines: 1,
              style: TextStyle(
                  fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(
            height: 9,
          ),
          MediaQuery.removePadding(
            context: context,
            removeBottom: false,
            removeLeft: false,
            removeRight: false,
            removeTop: false,
            child: SizedBox(
              width: double.infinity,
              height: ResponsiveInfo.isMobile(context) ? 100 : 130,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: List.generate(
                  productList.length,
                  (i) => SizedBox(
                    width: 90,
                    height: 100,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Center(
                          child: SizedBox(
                            height: 70,
                            width: 70,
                            child: productList[i].image != null &&
                                    Uri.tryParse(productList[i].image!)
                                            ?.isAbsolute ==
                                        false
                                ? Image.file(
                                    File('$SERVER_URL${productList[i].image!}'),
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Image.asset(
                                        Assets.noImageAvailable,
                                        fit: BoxFit.cover,
                                      );
                                    },
                                  )
                                : Image.network(
                                    productList[i].image ?? '',
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Image.asset(
                                        Assets.noImageAvailable,
                                        fit: BoxFit.cover,
                                      );
                                    },
                                  ),
                          ),
                        ),
                        Text(
                          productList[i].brandName,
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
        ],
      ),
    );
  }
}

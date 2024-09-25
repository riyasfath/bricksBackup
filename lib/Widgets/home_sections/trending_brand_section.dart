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
    double containerHeight = ResponsiveInfo.isMobile(context) ? 100 : 130;
    double avatarSize = ResponsiveInfo.isMobile(context) ? 66 : 70;
    double textFontSize = ResponsiveInfo.isMobile(context) ? 10 : 12;

    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        height: containerHeight + 50, 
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
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.start,
              ),
              
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeBottom: false,
                removeLeft: false,
                removeRight: false,
                removeTop: false, 
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: productList.length,
                  itemBuilder: (context, i) => SizedBox(
                    width: avatarSize + 20, 
                   
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          height: avatarSize,
                          width: avatarSize,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color:Color.fromARGB(255, 128, 233, 152),
                              width: 2.40,
                            ),
                          ),
                          child: ClipOval(
                            child: productList[i].image != null &&
                                    Uri.tryParse(productList[i].image!)?.isAbsolute == false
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
                        const SizedBox(height: 8),
                        Text(
                          productList[i].brandName,
                          maxLines: 2,
                          style: TextStyle(
                            fontSize: textFontSize,
                            fontWeight: FontWeight.bold,
                            color: const Color.fromARGB(255, 17, 61, 18),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}




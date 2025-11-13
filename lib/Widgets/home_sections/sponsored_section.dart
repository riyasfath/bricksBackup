import 'package:bricksnmix/Controller/BulkDealsController.dart';
import 'package:bricksnmix/Controller/home_controller/SponsorController.dart';
import 'package:bricksnmix/Widgets/home_sections/sponsored/sponsored_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/domain/sponsorModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SponsoredSectionPage extends StatefulWidget {
  final List<dynamic> productList;
  const SponsoredSectionPage({super.key, required this.productList});

  @override
  State<SponsoredSectionPage> createState() => _SponsoredSectionPageState();
}

class _SponsoredSectionPageState extends State<SponsoredSectionPage> {
  int AdsCurrentIndex = 0;
  late List<String> sponsorImg;
  final SponsorController sponsorController = Get.put(SponsorController());
  Bulkdealscontroller bulkdealscontroller = Get.put(Bulkdealscontroller());

  @override
  void initState() {
    super.initState();
    String SERVER_URL = ApiConfig.baseUrl;
    sponsorImg = widget.productList
        .map((product) {
          if (product is SponsorModel) {
            final imageUrl = product.image ?? '';
            if (imageUrl.isNotEmpty) {
              if (Uri.tryParse(imageUrl)?.isAbsolute == true) {
                return imageUrl;
              } else {
                return '$SERVER_URL$imageUrl';
              }
            }
          }
          return '';
        })
        .where((imageUrl) => imageUrl.isNotEmpty)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Sponsored".tr,
              maxLines: 1,
              style: TextStyle(
                color: Appcolors.black,
                fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Obx(
          () => sponsorController.isLoading.isTrue
              ? const SizedBox(
                  height: 130,
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                )
              : CarouselSlider.builder(
                  itemCount: sponsorImg.length,
                  itemBuilder: (context, index, realIdx) {
                    return InkWell(
                      onTap: () {
                        sponsorController.getProductWithSponsor(
                          widget.productList[index].sponsorId,
                        );
                        Get.to(() => const SponsoredPage());
                      },
                      child: Container(
                        height: height * 0.2,
                        width: width * width,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Appcolors.ordercolor,
                              Appcolors.yellow,
                            ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          borderRadius: BorderRadius.circular(10),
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
                                    Text(
                                      widget.productList[index].title,
                                      style: const TextStyle(
                                        color: Appcolors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      widget.productList[index].title,
                                      style: const TextStyle(
                                        color: Appcolors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 10,
                                      ),
                                    ),
                                    SizedBox(
                                      height: height * 0.02,
                                    ),
                                    const Text(
                                      "Starting From",
                                      style: TextStyle(
                                        color: Appcolors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Center(
                              child: SizedBox(
                                width: width * 0.4,
                                height: height * 0.25,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: AspectRatio(
                                    aspectRatio: 1.5,
                                    child: FittedBox(
                                      fit: BoxFit.fill,
                                      child: Image.network(
                                        sponsorImg[index],
                                        errorBuilder:
                                            (context, error, stackTrace) =>
                                                Image.asset(
                                                    Assets.noImageAvailable),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  options: CarouselOptions(
                    height: 130,
                    autoPlay: true,
                    enlargeCenterPage: true,
                    autoPlayCurve: Curves.easeInOut,
                    viewportFraction: 1.0,
                    onPageChanged: (index, reason) {
                      setState(() {
                        AdsCurrentIndex = index;
                      });
                    },
                  ),
                ),
        ),
      ],
    );
  }
}

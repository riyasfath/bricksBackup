import 'package:bricksnmix/Controller/home_controller/BannerController.dart';
import 'package:bricksnmix/Widgets/home_sections/banner_details/banner_details_page.dart';
import 'package:bricksnmix/domain/bannerModel.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BannerSection extends StatefulWidget {
  const BannerSection({super.key, required this.productList});
  final List<dynamic> productList;

  @override
  State<BannerSection> createState() => _BannerSectionState();
}

class _BannerSectionState extends State<BannerSection> {
  int AdsCurrentIndex = 0;
  late List<String> bannerImg;
  final BannerController bannerController = Get.put(BannerController());

  @override
  void initState() {
    super.initState();

    String SERVER_URL = ApiConfig.baseUrl;

    bannerImg = widget.productList
        .map((product) {
          if (product is BannerModel) {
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Obx(
          () => bannerController.isLoading.isTrue
              ? const SizedBox(
                  height: 130,
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                )
              : CarouselSlider.builder(
                  itemCount: bannerImg.length,
                  itemBuilder: (context, index, realIdx) {
                    return InkWell(
                      onTap: () {
                        bannerController.getProductWithBanner(
                          widget.productList[index].id,
                        );
                        Get.to(() => BannerDetailsPage(
                              bannerImage: bannerImg[index],
                            ));
                      },
                      child: Container(
                        // Adjust margin for closer spacing
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 3,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Image.network(
                          bannerImg[index],
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              Assets.noImageAvailable,
                              fit: BoxFit.cover,
                            );
                          },
                        ),
                      ),
                    );
                  },
                  options: CarouselOptions(
                    height: 80, // Reduced height for tighter layout
                    autoPlay: true,
                    // enlargeCenterPage: false,
                    enlargeCenterPage: true,
                    autoPlayCurve: Curves.easeInOut,
                    viewportFraction: 0.7, // Adjust to control visible spacing
                    onPageChanged: (index, reason) {
                      setState(() {
                        AdsCurrentIndex = index;
                      });
                    },
                  ),
                ),
        ),
        const SizedBox(height: 8), // Reduce spacing here
        AnimatedSmoothIndicator(
          activeIndex: AdsCurrentIndex,
          count: bannerImg.length,
          effect: const WormEffect(
            dotWidth: 8,
            dotHeight: 8,
            dotColor: Colors.grey,
            activeDotColor: Colors.black,
          ),
        ),
      ],
    );
  }
}

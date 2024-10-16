import 'package:bricksnmix/Controller/home_controller/BannerController.dart';
import 'package:bricksnmix/domain/bannerModel.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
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
      children: [
        Obx(
          () => bannerController.isLoading.isTrue
              ? const SizedBox(
                  height: 180,
                  width: double.infinity,
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                )
              : CarouselSlider(
                  options: CarouselOptions(
                    autoPlayCurve: Curves.fastOutSlowIn,
                    autoPlayAnimationDuration:
                        const Duration(milliseconds: 800),
                    autoPlayInterval: const Duration(seconds: 2),
                    autoPlay: true,
                    enlargeCenterPage: true,
                    aspectRatio: 2.3,
                    onPageChanged: (index, reason) {
                      setState(() {
                        AdsCurrentIndex = index;
                      });
                    },
                  ),
                  items: bannerImg.map((imageUrl) {
                    return Center(
                      child: Container(
                        height: 180,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(17.8),
                          shape: BoxShape.rectangle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 2.4,
                              offset: const Offset(0, 2),
                              spreadRadius: 1.2,
                            )
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Uri.tryParse(imageUrl)?.isAbsolute == true
                            ? Image.network(
                                imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  print(
                                      'Error loading image from network: $error');
                                  return Image.asset(
                                    Assets.noImageAvailable,
                                    fit: BoxFit.cover,
                                  );
                                },
                              )
                            : Image.asset(
                                Assets.noImageAvailable,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  print(
                                      'Error loading image from assets: $error');
                                  return const Icon(Icons.error);
                                },
                              ),
                      ),
                    );
                  }).toList(),
                ),
        ),
        const SizedBox(height: 16),
        if (bannerImg.isNotEmpty)
          AnimatedSmoothIndicator(
            activeIndex: AdsCurrentIndex,
            count: bannerImg.length,
            effect: const WormEffect(
              dotWidth: 12,
              dotHeight: 12,
              dotColor: Colors.grey,
              activeDotColor: Colors.black,
              paintStyle: PaintingStyle.fill,
            ),
          ),
      ],
    );
  }
}

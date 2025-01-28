import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/Screens/shopping_page/shopping_page.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:url_launcher/url_launcher.dart';

class BannerScreen extends StatefulWidget {
  const BannerScreen({super.key});

  @override
  State<BannerScreen> createState() => _BannerScreenState();
}

class _BannerScreenState extends State<BannerScreen> {
  final HomeCategoryController homeCategoryController =
      Get.put(HomeCategoryController());

  final List<String> bannerImg = [
    Assets.bannerone,
    Assets.bannertwo,
    Assets.bannerthree,
    Assets.bannerfour,
    Assets.bannerfive,
  ];

  int adsCurrentIndex = 0;

  void _handleBannerTap(int index) {
    switch (index) {
      case 0:
        homeCategoryController.getAllProducts();
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ShoppingPage()),
        );
        break;
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const Login()),
        );
        break;
      case 2:
        _launchURL('https://www.bricksnmix.com/seller/login');
        break;
      case 3:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ShoppingPage()),
        );
        break;
      case 4:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ShoppingPage()),
        );
        break;

      default:
        break;
    }
  }

  // Method to launch a URL
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    bool canOpen = await canLaunchUrl(uri);
    debugPrint('Can launch: $canOpen');

    bool launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    debugPrint('Launched: $launched');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CarouselSlider.builder(
          itemCount: bannerImg.length,
          itemBuilder: (context, index, realIdx) {
            return InkWell(
              onTap: () => _handleBannerTap(index),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 3,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  bannerImg[index],
                  fit: BoxFit.fill,
                  width: double.infinity,
                ),
              ),
            );
          },
          options: CarouselOptions(
            height: 128,
            autoPlay: true,
            enlargeCenterPage: true,
            autoPlayCurve: Curves.easeInOut,
            viewportFraction: 1.0,
            onPageChanged: (index, reason) {
              setState(() {
                adsCurrentIndex = index;
              });
            },
          ),
        ),
        const SizedBox(height: 8),
        AnimatedSmoothIndicator(
          activeIndex: adsCurrentIndex,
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

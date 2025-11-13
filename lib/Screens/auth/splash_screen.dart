import 'package:bricksnmix/Controller/GetStartedPageController.dart';
import 'package:bricksnmix/Screens/auth/user_login/sign_in.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              children: [
                buildPage(
                  context,
                  "Building Made Easy!",
                  "Find all your construction materials in one place – from cement to bricks, steel, and more. Get quality products at the best prices, delivered to your site.",
                  Assets.onboardImgOne,
                  "Next",
                ),
                buildPage(
                  context,
                  "All Construction Materials, One App!",
                  "Browse and purchase cement, bricks, steel, pipes, and everything you need for your project. Quality assured, with top brands",
                  Assets.onboardImgTwo,
                  "Next",
                ),
                buildPage(
                  context,
                  "Seamless Ordering, Quick Delivery!",
                  "Order in just a few taps and get materials delivered straight to your site on time. No more supplier delays!",
                  Assets.onboardImgThree,
                  "Next",
                ),
                buildPage(
                  context,
                  "Save More on Every Order!",
                  "Enjoy exclusive discounts and secure online payments. Pay with your preferred method and track your orders with ease",
                  Assets.onboardImgFour,
                  "Lets Get Started",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPage(
    BuildContext context,
    String title,
    String subtitle,
    String imageAsset,
    String buttonName,
  ) {
    return Column(
      children: [
        const SizedBox(height: 45),
        Expanded(
          flex: 1,
          child: Center(
            child: Padding(
              padding:
                  EdgeInsets.all(ResponsiveInfo.isMobile(context) ? 20 : 25),
              child: Center(
                child: Image.asset(
                  imageAsset,
                  width: double.infinity,
                  height: MediaQuery.of(context).size.width / 1.7,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          flex: 2,
          child: Stack(
            children: [
              Align(
                alignment: FractionalOffset.topCenter,
                child: SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                  child: ColorFiltered(
                    colorFilter: const ColorFilter.mode(
                      Appcolors.darkSpringGreen,
                      BlendMode.srcIn,
                    ),
                    child: Image.asset(
                      Assets.assetsOrangebg,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
              Align(
                alignment: FractionalOffset.topLeft,
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 50,
                    left: 20,
                    right: 25,
                    bottom: 10,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 55),
                      Text(
                        "\n$title",
                        style: TextStyle(
                          fontSize: ResponsiveInfo.isMobile(context) ? 25 : 30,
                          color: Appcolors.pureWhite,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: ResponsiveInfo.isMobile(context) ? 14 : 15,
                          color: Appcolors.pureWhite,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      const SizedBox(height: 25),
                      GetBuilder<Getstartedpagecontroller>(
                        init: Getstartedpagecontroller(),
                        builder: (controller) {
                          return Stack(
                            alignment: Alignment.center,
                            children: [
                              InkWell(
                                onTap: () async {
                                  if (currentPage < 3) {
                                    _pageController.nextPage(
                                      duration:
                                          const Duration(milliseconds: 500),
                                      curve: Curves.ease,
                                    );
                                  } else {
                                    SharedPreferences prefs =
                                        await SharedPreferences.getInstance();
                                    await prefs.setBool(
                                        'hasSeenOnboarding', true);

                                    Get.to(() => const SemiLogin());
                                  }
                                },
                                child: Container(
                                  height: 40,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Appcolors.yellowOrange,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                    child: Text(
                                      buttonName,
                                      style: const TextStyle(
                                        color: Appcolors.black,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Obx(() {
                                if (controller.buttonLoading.isTrue) {
                                  return const CircularProgressIndicator();
                                } else {
                                  return const SizedBox.shrink();
                                }
                              })
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 10),
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 20.0),
                          child: SmoothPageIndicator(
                            controller: _pageController,
                            count: 4,
                            effect: const WormEffect(
                              dotHeight: 8.0,
                              dotWidth: 8.0,
                              dotColor: Appcolors.pureWhite,
                              activeDotColor: Appcolors.yellowOrange,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Center(
                        child: Image.asset(Assets.newLogo),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

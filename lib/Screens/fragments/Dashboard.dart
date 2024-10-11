import 'package:bricksnmix/Controller/HomeController.dart';
import 'package:bricksnmix/Controller/home_controller/BannerController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingBrandController.dart';
import 'package:bricksnmix/Widgets/Appbar_widget.dart';
import 'package:bricksnmix/Widgets/home_sections/category_section.dart';
import 'package:bricksnmix/Widgets/home_sections/fast_moving_items_section.dart';
import 'package:bricksnmix/Widgets/home_sections/nearest_suppliers.dart';
import 'package:bricksnmix/Widgets/home_sections/banner_section.dart';
import 'package:bricksnmix/Widgets/home_sections/todays_bulk_details_sections.dart';
import 'package:bricksnmix/Widgets/home_sections/todays_special_offer_section.dart';
import 'package:bricksnmix/Widgets/home_sections/trending_brand_section.dart';
import 'package:bricksnmix/Widgets/home_sections/trending_products_sections.dart';
import 'package:bricksnmix/Widgets/home_sections/user_role_buttons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../designs/ResponsiveInfo.dart';
import '../../generated/appColors.dart';
import '../../generated/assets.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;

    HomeController homeController = Get.put(HomeController());
    final BannerController bannerController = Get.put(BannerController());

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Expanded(
              flex: 1,
              child: AppbarWidgett(),
            ),
            Expanded(
              flex: 6,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // const UserRoleButtons(),
                    // SizedBox(
                    //   height: height * 0.02,
                    // ),
                    const NearestSuppliers(),
                    GetBuilder(
                      init: BannerController(),
                      builder: (controller) {
                        return Obx(
                          () => controller.isLoading.isTrue
                              ? const SizedBox(
                                  height: 180,
                                  width: double.infinity,
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      color:
                                          Appcolors.circularprogressindicator,
                                    ),
                                  ),
                                )
                              : BannerSection(
                                  productList: controller.productList,
                                ),
                        );
                      },
                    ),
                    SizedBox(
                      height: ResponsiveInfo.isMobile(context) ? 10 : 20,
                    ),
                    CategorySection(),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    GetBuilder(
                      init: TrendingBrandController(),
                      builder: (controller) {
                        return Obx(
                          () => controller.isLoading.isTrue
                              ? SizedBox(
                                  height: 200,
                                  child: Center(
                                    child: LoadingAnimationWidget
                                        .staggeredDotsWave(
                                      color:
                                          Appcolors.circularprogressindicator,
                                      size: 35,
                                    ),
                                  ),
                                )
                              : TrendingBrandSection(
                                  productList: controller.productList,
                                ),
                        );
                      },
                    ),
                    SizedBox(height: height * 0.01),
                    const TrendingProductsSections(),
                    TodaysBulkDetailsSections(),
                    Image.asset(
                      Assets.homecategoryHirenow,
                      width: double.infinity,
                      height: MediaQuery.of(context).size.width / 1.95,
                    ),
                    const TodaysSpecialOfferSection(),
                    Image.asset(
                      Assets.homecategoryRewardpoints,
                      width: double.infinity,
                      height: MediaQuery.of(context).size.width / 1.97,
                    ),
                    Padding(
                      padding: EdgeInsets.all(
                          ResponsiveInfo.isMobile(context) ? 8 : 12),
                      child: Text(
                        "Fast Moving Items",
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const FastMovingItemsSection(),
                    Image.asset(
                      Assets.homecategoryLastposter,
                      width: double.infinity,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

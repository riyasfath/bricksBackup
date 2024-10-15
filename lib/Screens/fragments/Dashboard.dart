import 'package:bricksnmix/Controller/HomeController.dart';
import 'package:bricksnmix/Controller/home_controller/BannerController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingBrandController.dart';
import 'package:bricksnmix/Widgets/Appbar_widget.dart';
import 'package:bricksnmix/Widgets/home_sections/app_bar_widget.dart';
import 'package:bricksnmix/Widgets/home_sections/cart_location_bar.dart';
import 'package:bricksnmix/Widgets/home_sections/category_section.dart';
import 'package:bricksnmix/Widgets/home_sections/fast_moving_items_section.dart';
import 'package:bricksnmix/Widgets/home_sections/nearest_suppliers.dart';
import 'package:bricksnmix/Widgets/home_sections/banner_section.dart';
import 'package:bricksnmix/Widgets/home_sections/search_bar_widget.dart';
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
        child: Padding(
          padding: const EdgeInsets.only(
            left: 12.0,
            right: 12.0,
            top: 2,
            bottom: 2,
          ),
          child: Column(
            children: [
              const Expanded(
                flex: 1,
                child: AppBarWidget(),
              ),
              Expanded(
                flex: 6,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CartLocationBar(),
                      SizedBox(height: height * 0.01),
                      const SearchBarWidget(),
                      SizedBox(height: height * 0.01),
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
                      SizedBox(height: height * 0.01),
                      CategorySection(),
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
                      SizedBox(height: height * 0.01),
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
                      Text(
                        "Fast Moving Items",
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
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
      ),
    );
  }
}

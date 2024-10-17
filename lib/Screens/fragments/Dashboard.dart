import 'package:bricksnmix/Controller/HomeController.dart';
import 'package:bricksnmix/Controller/home_controller/BannerController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingBrandController.dart';
import 'package:bricksnmix/Controller/searchController.dart';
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
import 'package:bricksnmix/utils/call_and_message/call_service.dart';
import 'package:bricksnmix/utils/call_and_message/whatsapp_service.dart';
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
  bool isContainerExpanded = false;
  late HomeSearchController searchController;

  Future<List<String>> fetchPhoneNumbers() async {
    // Simulate an API call
    await Future.delayed(const Duration(seconds: 2));
    return ['+918848032490', '+918848032490', '+918848032490', '+918848032490'];
    // return ['+919746070811', '+918113859613', '+918714340081', '+919846801315'];
  }

  List<String> titles = [
    'Looking to buy new policy? call at',
    'Need help? Call at',
    'Looking for bank products? Call at',
    'Connect on Whatsapp',
  ];

  List<String> images = [
    Assets.supportImg,
    Assets.settingsImg,
    Assets.accBalanceImg,
    Assets.whatsappImg,
  ];

  // This function toggles the expanded state
  void toggleExpandedContainer(bool isExpanded) {
    setState(() {
      isContainerExpanded = isExpanded;
    });
  }

  // @override
  // void initState() {
  //   super.initState();
  // }
  @override
  void initState() {
    super.initState();
    searchController =
        Get.put(HomeSearchController()); // Initialize SearchController
  }

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    HomeController homeController = Get.put(HomeController());
    final BannerController bannerController = Get.put(BannerController());

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: 12.0,
                right: 12.0,
                top: 2,
                bottom: 2,
              ),
              child: Column(
                children: [
                  const SizedBox(height: 15),
                  AppBarWidget(onExpandToggle: toggleExpandedContainer),
                  Expanded(
                    flex: 6,
                    child: Stack(
                      children: [
                        SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const CartLocationBar(),
                              SizedBox(height: height * 0.01),
                              // const SearchBarWidget(),
                              SearchBarWidget(
                                onSearch: (query) {},
                              ),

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
                                                color: Appcolors
                                                    .circularprogressindicator,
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
                                                color: Appcolors
                                                    .circularprogressindicator,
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
                                height:
                                    MediaQuery.of(context).size.width / 1.95,
                              ),
                              const TodaysSpecialOfferSection(),
                              Image.asset(
                                Assets.homecategoryRewardpoints,
                                width: double.infinity,
                                height:
                                    MediaQuery.of(context).size.width / 1.97,
                              ),
                              Text(
                                "Fast Moving Items",
                                maxLines: 1,
                                style: TextStyle(
                                  fontSize: ResponsiveInfo.isMobile(context)
                                      ? 17
                                      : 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                              const FastMovingItemsSection(),
                              Image.asset(
                                Assets.homecategoryLastposter,
                                width: double.infinity,
                              ),

                              // Additional sections...
                            ],
                          ),
                        ),
                        if (isContainerExpanded)
                          Positioned(
                            top: height * 0.01,
                            left: width * 0.25,
                            right: width * 0.01,
                            child: Material(
                              elevation: 4,
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(15),
                                bottomRight: Radius.circular(15),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Container(
                                width: width * 0.5,
                                height: 350,
                                decoration: const BoxDecoration(
                                  border: Border(
                                    top: BorderSide(
                                      color: Appcolors.forestGreen,
                                      width: 5.0,
                                    ),
                                  ),
                                  color: Colors.white,
                                  borderRadius: BorderRadius.only(
                                    bottomRight: Radius.circular(15.0),
                                    bottomLeft: Radius.circular(15.0),
                                  ),
                                ),
                                child: FutureBuilder<List<String>>(
                                  future:
                                      fetchPhoneNumbers(), // Fetch the phone numbers from the API
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState ==
                                        ConnectionState.waiting) {
                                      return const Center(
                                        child: CircularProgressIndicator(),
                                      );
                                    } else if (snapshot.hasError) {
                                      return const Center(
                                        child: Text(
                                            'Error fetching phone numbers'),
                                      );
                                    } else if (!snapshot.hasData ||
                                        snapshot.data!.isEmpty) {
                                      return const Center(
                                        child: Text('No phone numbers found'),
                                      );
                                    } else {
                                      // Phone numbers from the API
                                      List<String> phoneNumbers =
                                          snapshot.data!;

                                      return ListView.separated(
                                        itemBuilder: (context, index) {
                                          return GestureDetector(
                                            onTap: () {
                                              // Handle onClick functionality here
                                              if (index != 3) {
                                                launchDialer(
                                                    phoneNumbers[index]);
                                              } else {
                                                whatsapp(phoneNumbers[3]);
                                              }
                                            },
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              height: height * 0.11,
                                              width: width,
                                              child: Row(
                                                children: [
                                                  // Image
                                                  Image.asset(
                                                    images[index],
                                                    height: 50,
                                                    width: 50,
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Flexible(
                                                          child: Text(
                                                            titles[index],
                                                            style:
                                                                const TextStyle(
                                                              color: Appcolors
                                                                  .black,
                                                              fontSize: 14,
                                                            ),
                                                            maxLines: 2,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                        ),
                                                        if (index != 3)
                                                          Text(
                                                            phoneNumbers[index],
                                                            style:
                                                                const TextStyle(
                                                              color: Appcolors
                                                                  .forestGreen,
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                        separatorBuilder: (context, index) =>
                                            const SizedBox(
                                          height: 1,
                                          child: Divider(
                                            color: Colors.grey,
                                          ),
                                        ),
                                        itemCount: images.length,
                                      );
                                    }
                                  },
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

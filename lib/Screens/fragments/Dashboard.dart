import 'package:bricksnmix/Controller/HomeController.dart';
import 'package:bricksnmix/Controller/home_controller/BannerController.dart';
import 'package:bricksnmix/Controller/home_controller/ConnectOptionController.dart';
import 'package:bricksnmix/Controller/home_controller/FastMovingItemsController.dart';
import 'package:bricksnmix/Controller/home_controller/SponsorController.dart';
import 'package:bricksnmix/Controller/home_controller/TodaySpecialOfferController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingBrandController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Controller/searchController.dart';
import 'package:bricksnmix/Widgets/brands_section.dart';
import 'package:bricksnmix/Widgets/home_sections/app_bar_widget.dart';
import 'package:bricksnmix/Widgets/home_sections/cart_location_bar.dart';
import 'package:bricksnmix/Widgets/home_sections/category_section.dart';
import 'package:bricksnmix/Widgets/home_sections/fast_moving_items.dart';
import 'package:bricksnmix/Widgets/home_sections/home_img_section/emi_option_poster.dart';
import 'package:bricksnmix/Widgets/home_sections/home_img_section/extra_percentage_poster.dart';
import 'package:bricksnmix/Widgets/home_sections/home_img_section/hire_pickup_poster.dart';
import 'package:bricksnmix/Widgets/home_sections/home_img_section/reward_point_poster.dart';
import 'package:bricksnmix/Widgets/home_sections/home_img_section/trust_poster.dart';
import 'package:bricksnmix/Widgets/home_sections/home_poster_last.dart';
import 'package:bricksnmix/Widgets/home_sections/nearest_suppliers.dart';
import 'package:bricksnmix/Widgets/home_sections/banner_section.dart';
import 'package:bricksnmix/Widgets/home_sections/search_bar_widget.dart';
import 'package:bricksnmix/Widgets/home_sections/subCategory.dart';
import 'package:bricksnmix/Widgets/home_sections/sponsored_section.dart';
import 'package:bricksnmix/Widgets/home_sections/offer_product_section.dart';
import 'package:bricksnmix/Widgets/home_sections/top_rated_product.dart';
import 'package:bricksnmix/Widgets/home_sections/trending_brand_section.dart';
import 'package:bricksnmix/Widgets/home_sections/trending_products_sections.dart';
import 'package:bricksnmix/domain/connect_option_model.dart';
import 'package:bricksnmix/utils/call_and_message/call_service.dart';
import 'package:bricksnmix/utils/call_and_message/whatsapp_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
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
  Trendingproductscontroller trendingproductscontroller =
      Get.put(Trendingproductscontroller());
  TodaySpecialOfferController todaySpecialOfferController =
      Get.put(TodaySpecialOfferController());
  FastmovingItemsController fastmovingItemsController =
      Get.put(FastmovingItemsController());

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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      trendingproductscontroller.getAllProducts();
      todaySpecialOfferController.getAllProducts();
      fastmovingItemsController.getAllProducts();
    });
    searchController = Get.put(HomeSearchController());
  }

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    Get.put(HomeController());
    Get.put(BannerController());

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
                              SearchBarWidget(
                                onSearch: (query) {},
                              ),
                              SizedBox(height: height * 0.01),
                              const NearestSuppliers(),
                              SizedBox(height: height * 0.01),
                              GetBuilder(
                                init: BannerController(),
                                builder: (controller) {
                                  return Obx(
                                    () => controller.isLoading.isTrue
                                        ? const SizedBox(
                                            height: 130,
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
                              SizedBox(height: height * 0.001),
                              CategorySection(),
                              SizedBox(height: height * 0.001),
                              const SubCategorySection(),
                              SizedBox(height: height * 0.001),
                              // GetBuilder(
                              //   init: TrendingBrandController(),
                              //   builder: (controller) {
                              //     return Obx(
                              //       () => controller.isLoading.isTrue
                              //           ? SizedBox(
                              //               height: 200,
                              //               child: Center(
                              //                 child: LoadingAnimationWidget
                              //                     .staggeredDotsWave(
                              //                   color: Appcolors
                              //                       .circularprogressindicator,
                              //                   size: 35,
                              //                 ),
                              //               ),
                              //             )
                              //           : TrendingBrandSection(
                              //               productList: controller.productList,
                              //             ),
                              //     );
                              //   },
                              // ),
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
                                        : BrandSection(
                                            // productList: controller.productList,
                                            ),
                                  );
                                },
                              ),

                              const TrendingProductsSections(),
                              SizedBox(height: height * 0.015),
                              GetBuilder(
                                init: SponsorController(),
                                builder: (controller) {
                                  return Obx(
                                    () => controller.isLoading.isTrue
                                        ? const SizedBox(
                                            height: 130,
                                            width: double.infinity,
                                            child: Center(
                                              child: CircularProgressIndicator(
                                                color: Appcolors
                                                    .circularprogressindicator,
                                              ),
                                            ),
                                          )
                                        : SponsoredSectionPage(
                                            productList:
                                                controller.sponsorListList,
                                          ),
                                  );
                                },
                              ),
                              SizedBox(height: height * 0.015),
                              const OfferProductSection(),
                              SizedBox(height: height * 0.015),
                              const HirePickupPoster(),
                              const TopRatedProductSections(),
                              const ExtraPercentagePoster(),
                              const FastMovingItemSection(),
                              SizedBox(height: height * 0.015),
                              const RewardPointPoster(),
                              SizedBox(height: height * 0.015),
                              const TrustPoster(),
                              const EmiOptionPoster(),

                              // Text(
                              //   "Fast Moving Items",
                              //   maxLines: 1,
                              //   style: TextStyle(
                              //     fontSize: ResponsiveInfo.isMobile(context)
                              //         ? 17
                              //         : 20,
                              //     fontWeight: FontWeight.bold,
                              //     color: Colors.black,
                              //   ),
                              // ),
                              // SizedBox(height: height * 0.01),
                              // const FastMovingItemsSection(),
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
                                child: Obx(() {
                                  final connectOptionController =
                                      Get.put(ConnectOptionController());
                                  if (connectOptionController.isLoading.value) {
                                    return const Center(
                                      child: CircularProgressIndicator(),
                                    );
                                  } else if (connectOptionController
                                      .connectDataList.isEmpty) {
                                    return const Center(
                                      child: Text('No contact details found'),
                                    );
                                  } else {
                                    return ListView.separated(
                                      itemBuilder: (context, index) {
                                        ContactModel contact =
                                            connectOptionController
                                                .connectDataList[index];
                                        return GestureDetector(
                                          onTap: () {
                                            // Handle onClick functionality here
                                            if (index != 3) {
                                              launchDialer(contact.phoneNumber);
                                            } else {
                                              whatsapp(contact.phoneNumber);
                                            }
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(8.0),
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
                                                            color:
                                                                Appcolors.black,
                                                            fontSize: 14,
                                                          ),
                                                          maxLines: 2,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                      Text(
                                                        contact.phoneNumber,
                                                        style: const TextStyle(
                                                          color: Appcolors
                                                              .forestGreen,
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.bold,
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
                                      itemCount: connectOptionController
                                          .connectDataList.length,
                                    );
                                  }
                                }),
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

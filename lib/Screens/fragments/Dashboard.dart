import 'package:bricksnmix/Controller/HomeController.dart';
import 'package:bricksnmix/Controller/home_controller/LocationController.dart';
import 'package:bricksnmix/Controller/home_controller/SponsorController.dart';
import 'package:bricksnmix/Controller/profile_controller/ProfileController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Controller/home_controller/BannerController.dart';
import 'package:bricksnmix/Controller/home_controller/BrandController.dart';
import 'package:bricksnmix/Controller/home_controller/ConnectOptionController.dart';
import 'package:bricksnmix/Controller/home_controller/FastMovingItemsController.dart';
import 'package:bricksnmix/Controller/home_controller/NearestController.dart';
import 'package:bricksnmix/Controller/home_controller/OfferProductController.dart';
import 'package:bricksnmix/Controller/home_controller/TrendingProductsController.dart';
import 'package:bricksnmix/Controller/searchController.dart';
import 'package:bricksnmix/Screens/banner/banner_screen.dart';
import 'package:bricksnmix/Screens/banner/sponserd_screen.dart';
import 'package:bricksnmix/Widgets/brands_section.dart';
import 'package:bricksnmix/Widgets/home_sections/app_bar_widget.dart';
import 'package:bricksnmix/Widgets/home_sections/category_section.dart';
import 'package:bricksnmix/Widgets/home_sections/fast_moving_items.dart';
import 'package:bricksnmix/Widgets/home_sections/home_img_section/trust_poster.dart';
import 'package:bricksnmix/Widgets/home_sections/nearest_suppliers.dart';
import 'package:bricksnmix/Widgets/home_sections/search_bar_widget.dart';
import 'package:bricksnmix/Widgets/home_sections/sponsored_section.dart';
import 'package:bricksnmix/Widgets/home_sections/subCategory.dart';
import 'package:bricksnmix/Widgets/home_sections/offer_product_section.dart';
import 'package:bricksnmix/Widgets/home_sections/top_rated_product.dart';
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
  OfferProductController todaySpecialOfferController =
      Get.put(OfferProductController());
  FastmovingItemsController fastmovingItemsController =
      Get.put(FastmovingItemsController());
  NearestSuppliersController nearestSuppliersController =
      Get.put(NearestSuppliersController());
  LocationSupplierController locationSupplierController =
      Get.put(LocationSupplierController());
  AccessController accessController = Get.put(AccessController());
  ProfileController profileController = Get.put(ProfileController());

  Future<List<String>> fetchPhoneNumbers() async {
    // Simulate an API call
    await Future.delayed(const Duration(seconds: 2));
    return ['+918594005250', '+918594005250', '+918594005250', '+918594005250'];
    // return ['+919746070811', '+918113859613', '+918714340081', '+919846801315'];
  }

  List<String> titles = [
    'Need help? Call at',
    'Looking to buy new policy? call at',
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
    profileController.getSimpleUserProfile();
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
                  // const SizedBox(height: 5),
                  // Obx(
                  //   () => accessController.profileCompletionStatus.isTrue
                  //       ? const SizedBox()
                  //       : const Align(
                  //           alignment: Alignment.topRight,
                  //           child: Text(
                  //             "Complete Your Profile!",
                  //             style: TextStyle(
                  //               color: Appcolors.red,
                  //               fontSize: 10,
                  //               fontWeight: FontWeight.bold,
                  //             ),
                  //           ),
                  //         ),
                  // ),
                  // const SizedBox(height: 3),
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
                              SizedBox(height: height * 0.01),
                              //const CartLocationBar(),
                              SizedBox(height: height * 0.01),
                              SearchBarWidget(
                                onSearch: (query) {},
                              ),
                              SizedBox(height: height * 0.01),

                              // Nearest Supllier

                              // GetBuilder(
                              //   init: Brandcontroller(),
                              //   builder: (controller) {
                              //     return Obx(
                              //       () => controller.isBrandApiLoading.isTrue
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
                              //           : BrandSection(
                              //               productList:
                              //                   controller.brandsListList,
                              //             ),
                              //     );
                              //   },
                              // ),

                              Obx(() {
                                final controller = locationSupplierController;

                                // Show loading spinner while initializing or fetching
                                if (controller.isInitializing.isTrue ||
                                    controller.nearestSupplierLoading.isTrue) {
                                  return const SizedBox(
                                    height: 130,
                                    width: double.infinity,
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        color:
                                            Appcolors.circularprogressindicator,
                                      ),
                                    ),
                                  );
                                }

                                // Hide if user is not in selected country
                                if (!controller.isInsideSelectedCountry.value) {
                                  return const SizedBox
                                      .shrink(); // Completely hidden
                                }

                                //  Hide if no suppliers available
                                if (controller.nearestSuppliers.isEmpty) {
                                  return const SizedBox
                                      .shrink(); // Completely hidden
                                }

                                // Show suppliers when everything is good
                                return const NearestSuppliers();
                              }),
                              SizedBox(height: height * 0.01),

                              // should need to command when add to playstore
                              // GetBuilder(
                              //   init: BannerController(),
                              //   builder: (controller) {
                              //     return Obx(
                              //       () => controller.isLoading.isTrue
                              //           ? const SizedBox(
                              //               height: 130,
                              //               width: double.infinity,
                              //               child: Center(
                              //                 child: CircularProgressIndicator(
                              //                   color: Appcolors
                              //                       .circularprogressindicator,
                              //                 ),
                              //               ),
                              //             )
                              //           : controller.productList.isEmpty
                              //               ? const SizedBox()
                              //               : BannerSection(
                              //                   productList:
                              //                       controller.productList,
                              //                 ),
                              //     );
                              //   },
                              // ),
                              const BannerScreen(),
                              SizedBox(height: height * 0.001),
                              CategorySection(),
                              SizedBox(height: height * 0.01),
                              const SubCategorySection(),
                              SizedBox(height: height * 0.01),
                              GetBuilder(
                                init: Brandcontroller(),
                                builder: (controller) {
                                  return Obx(
                                    () => controller.isBrandApiLoading.isTrue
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
                                            productList:
                                                controller.brandsListList,
                                          ),
                                  );
                                },
                              ),
                              const TrendingProductsSections(),
                              SizedBox(height: height * 0.015),

                              // should need to command when add to playstore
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
                                        : controller.sponsorListList.isEmpty
                                            ? const SizedBox()
                                            : SponsoredSectionPage(
                                                productList:
                                                    controller.sponsorListList,
                                              ),
                                  );
                                },
                              ),
                              const SponseredScreen(),
                              SizedBox(height: height * 0.015),
                              const OfferProductSection(),
                              SizedBox(height: height * 0.015),
                              // const HirePickupPoster(),
                              const TopRatedProductSection(),
                              SizedBox(height: height * 0.015),
                              // const ExtraPercentagePoster(),
                              const FastMovingItemSection(),
                              SizedBox(height: height * 0.015),
                              // const RewardPointPoster(),
                              const TrustPoster(),
                              // const EmiOptionPoster(),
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
                                height: 100,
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
                                                .connectDataList[1];
                                        return GestureDetector(
                                          onTap: () {
                                            launchDialer(contact.phoneNumber);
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
                                                  images[0],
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
                                                          titles[0],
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
                                      itemCount: 1,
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

import 'package:bricksnmix/Controller/BulkDealsController.dart';
import 'package:bricksnmix/Controller/home_controller/BannerController.dart';
import 'package:bricksnmix/Widgets/home_sections/banner_details/banner_details_page.dart';
import 'package:bricksnmix/Widgets/home_sections/sponsored/sponsored_page.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/domain/bannerModel.dart';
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
  late List<String> bannerImg;
  final BannerController bannerController = Get.put(BannerController());
  Bulkdealscontroller bulkdealscontroller = Get.put(Bulkdealscontroller());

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
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Sponsored",
              maxLines: 1,
              style: TextStyle(
                color: Appcolors.black,
                fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            // InkWell(
            //   onTap: () {
            //     bulkdealscontroller.scrollToRight();
            //   },
            //   child: Image.asset(
            //     'assets/homecategory/blackarrow.png',
            //     width: 30,
            //     height: 27,
            //     fit: BoxFit.fill,
            //   ),
            // ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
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
                    height: 120,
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

// class TodaysBulkDetailsSections extends StatelessWidget {
//   TodaysBulkDetailsSections({super.key});
//   // List<String> datas = ['bulk1.png', 'bulkscrollimage.png'];

//   @override
//   Widget build(BuildContext context) {
//     Bulkdealscontroller bulkdealscontroller = Get.put(Bulkdealscontroller());
//     return SizedBox(
//       width: double.infinity,
//       //height: MediaQuery.of(context).size.width / 2.3,
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "Sponsored",
//                 maxLines: 1,
//                 style: TextStyle(
//                   color: Appcolors.black,
//                   fontSize: ResponsiveInfo.isMobile(context) ? 17 : 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               InkWell(
//                 onTap: () {
//                   bulkdealscontroller.scrollToRight();
//                 },
//                 child: Image.asset(
//                   'assets/homecategory/blackarrow.png',
//                   width: 30,
//                   height: 27,
//                   fit: BoxFit.fill,
//                 ),
//               ),
//             ],
//           ),
//           Obx(
//             () => bulkdealscontroller.isLoading.isTrue
//                 ? const Center(child: CircularProgressIndicator())
//                 : MediaQuery.removePadding(
//                     context: context,
//                     removeBottom: false,
//                     removeLeft: false,
//                     removeRight: false,
//                     removeTop: false,
//                     child: SizedBox(
//                       width: double.infinity,
//                       height: ResponsiveInfo.isMobile(context) ? 100 : 110,
//                       child: GestureDetector(
//                         child: ListView(
//                           controller: bulkdealscontroller.scrollController,
//                           scrollDirection: Axis.horizontal,
//                           padding: EdgeInsets.fromLTRB(
//                             ResponsiveInfo.isMobile(context) ? 10 : 15,
//                             0,
//                             ResponsiveInfo.isMobile(context) ? 10 : 15,
//                             0,
//                           ),
//                           children: List.generate(
//                             datas.length,
//                             (i) => Padding(
//                               padding: EdgeInsets.fromLTRB(
//                                 ResponsiveInfo.isMobile(context) ? 5 : 10,
//                                 0,
//                                 ResponsiveInfo.isMobile(context) ? 5 : 10,
//                                 0,
//                               ),
//                               child: Image.asset(
//                                 'assets/homecategory/${datas[i]}',
//                                 width: ResponsiveInfo.isMobile(context)
//                                     ? 237
//                                     : 300,
//                                 height:
//                                     ResponsiveInfo.isMobile(context) ? 98 : 105,
//                                 fit: BoxFit.fill,
//                               ),
//                             ),
//                           ),
//                         ),
//                         onTap: () {
//                           Get.to(() => const SponsoredPage());
//                         },
//                       ),
//                     ),
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
// }

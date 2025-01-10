import 'package:bricksnmix/Controller/home_controller/BrandController.dart';
import 'package:bricksnmix/Controller/home_controller/NearestController.dart';
import 'package:bricksnmix/Controller/home_controller/SponsorController.dart';
import 'package:bricksnmix/Screens/nearest_suppliers/3_nearest_supplier.dart';
import 'package:bricksnmix/Screens/nearest_suppliers/5_nearest_brand_section.dart';
import 'package:bricksnmix/Screens/nearest_suppliers/6_nearest_our_offers.dart';
import 'package:bricksnmix/Screens/nearest_suppliers/4_nearest_our_product.dart';
import 'package:bricksnmix/Widgets/brands_section.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '2_nearst_banner.dart';

class NearestSuppliersDetailsPage extends StatefulWidget {
  final String supplierName;
  final int supplierId;

  const NearestSuppliersDetailsPage({
    super.key,
    required this.supplierName,
    required this.supplierId,
  });

  @override
  State<NearestSuppliersDetailsPage> createState() =>
      _NearestSuppliersDetailsPageState();
}

class _NearestSuppliersDetailsPageState
    extends State<NearestSuppliersDetailsPage> {
  final SponsorController sponsorController = Get.put(SponsorController());
  final NearestSuppliersController nearestSuppliersController =
      Get.put(NearestSuppliersController());

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var height = screenSize.height;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolors.pureWhite,
        title: Text(
          widget.supplierName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Obx(() {
                return nearestSuppliersController.supplierSponsorLoading.isTrue
                    ? SizedBox(
                        height: 200,
                        child: Center(
                          child: LoadingAnimationWidget.staggeredDotsWave(
                            color: Appcolors.circularprogressindicator,
                            size: 35,
                          ),
                        ),
                      )
                    : NearestBanner(
                        productList:
                            nearestSuppliersController.supplierSponsorList,
                      );
              }),
              SizedBox(height: height * 0.01),
              GetBuilder(
                init: NearestSuppliersController(),
                builder: (controller) {
                  return Obx(
                    () => controller.supplierBrandLoading.isTrue
                        ? SizedBox(
                            height: 200,
                            child: Center(
                              child: LoadingAnimationWidget.staggeredDotsWave(
                                color: Appcolors.circularprogressindicator,
                                size: 35,
                              ),
                            ),
                          )
                        : NearestBrandSection(
                            productList: controller.supplierBrandList,
                          ),
                  );
                },
              ),
              // const NearestSupplierLocation(),
              // Obx(() {
              //   return nearestSuppliersController.supplierProductLoading.isTrue
              //       ? const Center(child: CircularProgressIndicator())
              //       : const NearestOurProduct();
              // }),
              const NearestOurProduct(),
              const NearestOurOffers()
            ],
          ),
        ),
      ),
    );
  }
}

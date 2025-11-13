import 'package:bricksnmix/Controller/home_controller/NearestController.dart';
import 'package:bricksnmix/Screens/nearest_suppliers/1_nearest_suppliers_details.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NearestSuppliers extends StatelessWidget {
  const NearestSuppliers({super.key});

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;
    final NearestSuppliersController controller =
        Get.put(NearestSuppliersController());

    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Nearest Suppliers".tr,
            maxLines: 1,
            style: TextStyle(
              color: Appcolors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          MediaQuery.removePadding(
            context: context,
            removeBottom: false,
            removeLeft: false,
            removeRight: false,
            removeTop: false,
            child: SizedBox(
              width: double.infinity,
              height: ResponsiveInfo.isMobile(context) ? 80 : 100,
              child: Obx(() {
                if (controller.isLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                } else if (controller.getErrorMessage.isNotEmpty) {
                  return Center(
                      // child: Text('Error: ${controller.getErrorMessage}'
                      // )
                      child: Text(
                          'Location services are disabled. Please enable location.'
                              .tr));
                } else if (controller.nearestSuppliers.isEmpty) {
                  if (!controller.isPopupShown.value) {
                    Future.delayed(Duration.zero, () {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) {
                          return AlertDialog(
                            backgroundColor: Appcolors.pureWhite,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            title: const Row(
                              children: [
                                Icon(
                                  Icons.warning,
                                  color: Appcolors.red,
                                  size: 24,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'No Suppliers Nearby',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                            content: const Text(
                              "We couldn't find any suppliers within a 10 km radius. Please try again later or move to another location.",
                              textAlign: TextAlign.justify,
                              style: TextStyle(fontSize: 16),
                            ),
                            actionsAlignment: MainAxisAlignment.end,
                            actions: [
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  controller.setPopupShown(true);
                                  controller.fetchNearestSuppliers();
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Appcolors.blueAccent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                child: const Text(
                                  'Try Again',
                                  style: TextStyle(color: Appcolors.pureWhite),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  controller.setPopupShown(true);
                                },
                                child: const Text(
                                  'OK',
                                  style: TextStyle(
                                    color: Appcolors.blueAccent,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    });
                  }
                  return const Center(
                    child: Text(
                      "We couldn't find any suppliers within a 10 km radius. Please try again later or move to another location.",
                    ),
                  );
                } else {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.nearestSuppliers.length,
                    itemBuilder: (context, i) {
                      final supplier = controller.nearestSuppliers[i];
                      return InkWell(
                        onTap: () {
                          final supplier = controller.nearestSuppliers[i];
                          controller.getAllSupplierBrands(supplier.sellerId);
                          controller.getAllSponsorsById(supplier.sellerId);
                          controller.getAllProductsById(supplier.sellerId);
                          controller.getOfferProductsById(supplier.sellerId);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => NearestSuppliersDetailsPage(
                                supplierName: supplier.name,
                                supplierId: supplier.sellerId,
                              ),
                            ),
                          );
                        },
                        child: SizedBox(
                          width: 80,
                          height: 80,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                width:
                                    ResponsiveInfo.isMobile(context) ? 50 : 70,
                                height:
                                    ResponsiveInfo.isMobile(context) ? 50 : 70,
                                child: Center(
                                  child: Image.network(
                                    '$SERVER_URL${supplier.logo}',
                                    width: ResponsiveInfo.isMobile(context)
                                        ? 50
                                        : 60,
                                    height: ResponsiveInfo.isMobile(context)
                                        ? 50
                                        : 60,
                                  ),
                                ),
                              ),
                              Text(
                                supplier.name,
                                maxLines: 2,
                                style: TextStyle(
                                  fontSize: ResponsiveInfo.isMobile(context)
                                      ? 10
                                      : 13,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
              }),
            ),
          ),
        ],
      ),
    );
  }
}

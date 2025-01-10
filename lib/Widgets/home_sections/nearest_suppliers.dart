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
    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;
    String SERVER_URL = ApiConfig.baseUrl;
    final NearestSuppliersController controller =
        Get.put(NearestSuppliersController());

    controller.fetchNearestSuppliers(
      latitude: 11.8745,
      longitude: 75.3704,
      radius: 15,
    );
    // controller.fetchNearestSuppliers();

    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Nearest Suppliers",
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
                  //  if (controller.isLoadingState.value)
                  return const Center(child: CircularProgressIndicator());
                } else if (controller.getErrorMessage.isNotEmpty) {
                  return Center(
                      child: Text('Error: ${controller.getErrorMessage}'));
                } else if (controller.nearestSuppliers.isEmpty) {
                  return const Center(child: Text("No suppliers found."));
                } else {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.nearestSuppliers.length,
                    itemBuilder: (context, i) {
                      final supplier = controller.nearestSuppliers[i];
                      return InkWell(
                        onTap: () {
                          final supplier = controller.nearestSuppliers[i];
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (context) =>
                          //         const NearestSuppliersDetailsPage(),
                          //   ),
                          // );
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => NearestSuppliersDetailsPage(
                                supplierName: supplier.name,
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

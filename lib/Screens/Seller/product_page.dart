import 'package:bricksnmix/Controller/seller/sellerProductController.dart';
import 'package:bricksnmix/Custom_Widget/popups/product_delete_popup.dart';
import 'package:bricksnmix/Screens/Seller/add_product.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    String SERVER_URL = ApiConfig.baseUrl;
    final SellerProductController productController =
        Get.put(SellerProductController());
    productController.onInit();

    var screeenSize = MediaQuery.of(context).size;
    var width = screeenSize.width;
    var height = screeenSize.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Product",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.offAll(() => const ());
          },
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 16,
          right: 16,
          top: 8,
          bottom: 20,
        ),
        child: Column(
          children: [
            Container(
              color: Appcolors.headerLineColor,
              height: 1,
              width: double.infinity,
            ),
            SizedBox(
              height: height * 0.03,
            ),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Appcolors.black,
                      ),
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      color: Appcolors.pureWhite,
                    ),
                    width: double.infinity,
                    height: height * 0.06,
                    child: const TextField(
                      style: TextStyle(fontSize: 16),
                      decoration: InputDecoration(
                        suffixIcon: Icon(
                          Icons.search,
                          size: 25,
                          color: Appcolors.black,
                        ),
                        border: InputBorder.none,
                        hintText: '\t Search..',
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: width * 0.035,
                ),
                Stack(
                  children: [
                    Align(
                      alignment: FractionalOffset.center,
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Appcolors.black,
                          ),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
                          color: Appcolors.pureWhite,
                        ),
                        width: width * 0.13,
                        height: height * 0.06,
                        child: Image.asset(
                          Assets.searchSettingsIcon,
                          width: width * 0.05,
                          height: height * 0.05,
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
            SizedBox(
              height: height * 0.03,
            ),
            Expanded(
              // Add this to fix the error
              child: RefreshIndicator(
                onRefresh: () async {
                  await productController.fetchProducts();
                },
                child: GetBuilder(
                  init: SellerProductController(),
                  builder: (controller) {
                    return Obx(
                      () => controller.isLoading.isTrue
                          ? const Center(
                              child: CircularProgressIndicator(),
                            )
                          : controller.products.isEmpty
                              ? Image.asset(
                                  Assets.noDataFoundImg,
                                )
                              : ListView.separated(
                                  separatorBuilder: (context, index) =>
                                      Container(
                                    height: 20.0,
                                    color: Appcolors.transparent,
                                  ),
                                  itemCount: controller.products.length,
                                  itemBuilder: (context, index) {
                                    return Container(
                                      height: height * 0.31,
                                      width: width * width,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          width: 1,
                                          color: Appcolors.grey,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          left: 15,
                                          right: 15,
                                        ),
                                        child: Column(
                                          children: [
                                            SizedBox(
                                              height: height * 0.13,
                                              width: width * width,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Center(
                                                    child: SizedBox(
                                                      height: height * 0.1,
                                                      width: width * 0.14,
                                                      child: controller
                                                                      .products[
                                                                          index]
                                                                      .image !=
                                                                  null &&
                                                              Uri.tryParse(controller
                                                                          .products[
                                                                              index]
                                                                          .image!)
                                                                      ?.isAbsolute ==
                                                                  false
                                                          ? Image.network(
                                                              '$SERVER_URL${controller.products[index].image}',
                                                              fit: BoxFit.cover,
                                                              errorBuilder: (context,
                                                                      error,
                                                                      stackTrace) =>
                                                                  Image.asset(Assets
                                                                      .noImageAvailable),
                                                            )
                                                          : Image.asset(
                                                              Assets
                                                                  .noImageAvailable,
                                                            ),
                                                    ),
                                                  ),
                                                  Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        controller
                                                            .products[index]
                                                            .name,
                                                        style: const TextStyle(
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                      const Text(
                                                        "Category: Masonry",
                                                        style: TextStyle(
                                                          fontSize: 15,
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                  // Delete icon with onTap popup confirmation
                                                  GestureDetector(
                                                    onTap: () {
                                                      showDeleteDialog(
                                                        context,
                                                        controller
                                                            .products[index].id,
                                                      );
                                                    },
                                                    child: Image.asset(
                                                      Assets.deleteIcon,
                                                      width: width * 0.18,
                                                      height: height * 0.1,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            Container(
                                              color: Appcolors.headerLineColor,
                                              height: 1,
                                              width: double.infinity,
                                            ),
                                            SizedBox(
                                              height: height * 0.085,
                                              width: width * width,
                                              child: Row(
                                                children: [
                                                  const Text(
                                                    "Add more image",
                                                    style: TextStyle(
                                                      fontSize: 17,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width * 0.30,
                                                  ),
                                                  SizedBox(
                                                    width: width * 0.10,
                                                    height: height * 0.05,
                                                    child: DottedBorder(
                                                      color: Appcolors.black,
                                                      strokeWidth: 1,
                                                      borderType:
                                                          BorderType.RRect,
                                                      radius:
                                                          const Radius.circular(
                                                              8),
                                                      child: const Center(
                                                        child: Text(
                                                          "+",
                                                          style: TextStyle(
                                                            fontSize: 28,
                                                            color:
                                                                Appcolors.black,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            Container(
                                              color: Appcolors.headerLineColor,
                                              height: 1,
                                              width: double.infinity,
                                            ),
                                            SizedBox(
                                              height: height * 0.085,
                                              width: width * width,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  const Text(
                                                    "Edit product details",
                                                    style: TextStyle(
                                                      fontSize: 17,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  InkWell(
                                                    // onTap: () => Get.to(() =>
                                                    //     const EditProduct()),
                                                    child: Align(
                                                      alignment:
                                                          Alignment.bottomRight,
                                                      child: Image.asset(
                                                        Assets.editIcon,
                                                        width: width * 0.23,
                                                        height: height * 0.1,
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(
              height: height * 0.010,
            ),
            InkWell(
              onTap: () {
                Get.to(() => const AddProduct());
              },
              child: Container(
                height: height * 0.12,
                width: width * width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    width: 1,
                    color: Appcolors.grey,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Text(
                      "Add product",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      width: height * 0.05,
                    ),
                    ClipOval(
                      child: Container(
                        height: height * 0.06,
                        width: width * 0.14,
                        decoration: BoxDecoration(
                          color: Appcolors.pureWhite,
                          border: Border.all(
                            color: Appcolors.forestGreen,
                            width: 2,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text(
                            '+',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Appcolors.forestGreen,
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

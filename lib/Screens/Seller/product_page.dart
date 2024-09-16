import 'package:bricksnmix/Controller/seller/sellerproductconroller.dart';
import 'package:bricksnmix/Screens/Seller/add_product.dart';
import 'package:bricksnmix/Screens/sellers_dashboardscreen.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    final SellerProductController productController =
        Get.put(SellerProductController());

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
            Get.offAll(() => SellersDashboardscreen());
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
                  width: width * 0.02,
                ),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Appcolors.black,
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    color: Appcolors.pureWhite,
                  ),
                  width: width * 0.12,
                  height: height * 0.06,
                  child: Image.asset(
                    Assets.searchSettingsIcon,
                    width: width * 0.05,
                    height: height * 0.05,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: height * 0.03,
            ),
            // Product List
            Expanded(
              child: Obx(() {
                if (productController.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (productController.products.isEmpty) {
                  return const Center(child: Text('Empty Product'));
                }

                // Display the product list
                return ListView.separated(
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 20.0),
                  itemCount: productController.products.length,
                  itemBuilder: (context, index) {
                    final product = productController.products[index];
                    return Container(
                      height: height * 0.31,
                      width: width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(width: 1, color: Appcolors.grey),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Column(
                          children: [
                            SizedBox(
                              height: height * 0.10,
                              child: Row(
                                children: [
                                  Flexible(
                                    flex: 2,
                                    child: product.image != null
                                        ? Image.network(
                                            product.image!,
                                            fit: BoxFit.cover,
                                            height: height * 0.15,
                                          )
                                        : Image.asset(
                                            Assets.sampleImg,
                                            fit: BoxFit.cover,
                                            height: height * 0.15,
                                          ),
                                  ),
                                  SizedBox(width: width * 0.02),
                                  Flexible(
                                    flex: 5,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            product.name,
                                            style: const TextStyle(
                                              fontSize: 17,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 2,
                                          ),
                                          Text(
                                            "Stock: ${product.stock}",
                                            style:
                                                const TextStyle(fontSize: 15),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: width * 0.03),
                                  // Spacer to push the delete icon to the far right
                                  const Spacer(),
                                  // Delete Icon aligned to the right
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: SizedBox(
                                      width: width * 0.07,
                                      child: Image.asset(
                                        Assets.deleteIcon,
                                        fit: BoxFit.cover,
                                        height: height * 0.05,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(color: Appcolors.headerLineColor),
                            Row(
                              children: [
                                const Text(
                                  "Add more image",
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Spacer(),
                                DottedBorder(
                                  color: Appcolors.black,
                                  strokeWidth: 1,
                                  borderType: BorderType.RRect,
                                  radius: const Radius.circular(8),
                                  child: const Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 5),
                                    child: Text(
                                      "+",
                                      style: TextStyle(
                                        fontSize: 28,
                                        color: Appcolors.black,
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                            Divider(color: Appcolors.headerLineColor),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Edit product details",
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                // Edit Icon aligned to the right
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Image.asset(
                                    Assets.editIcon,
                                    width: width * 0.18,
                                    height: height * 0.1,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
            SizedBox(height: height * 0.01),

            InkWell(
              onTap: () {
                Get.to(() => const AddProduct());
              },
              child: Container(
                height: height * 0.12,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(width: 1, color: Appcolors.grey),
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
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/ProductDetailsController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpdateBottomSheet extends StatelessWidget {
  final TextEditingController dialogController;
  final Function(int) onUpdate;
  final int productId;

  const UpdateBottomSheet({
    super.key,
    required this.dialogController,
    required this.onUpdate,
    required this.productId,
  });

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    ProductDetailsController productDetailsController =
        Get.put(ProductDetailsController());
    CartController cartController = Get.put(CartController());
    productDetailsController.changeIndex();

    int selectedQuantity = 0;

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(16.0)),
      child: Container(
        color: Appcolors.pureWhite,
        child: Padding(
          padding: EdgeInsets.only(
            left: 18.0,
            right: 18.0,
            top: 18.0,
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Enter Quantity",
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                  color: Appcolors.black,
                ),
              ),
              SizedBox(height: height * 0.02),
              TextField(
                controller: dialogController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Enter quantity",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: const BorderSide(color: Colors.green),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: const BorderSide(color: Colors.green),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: const BorderSide(color: Colors.green, width: 2),
                  ),
                ),
                onChanged: (value) {
                  selectedQuantity = int.tryParse(value) ?? selectedQuantity;
                },
              ),
              SizedBox(height: height * 0.02),
              Obx(
                () => productDetailsController.isMinimumQuantityLoading.isTrue
                    ? const CircularProgressIndicator()
                    : SingleChildScrollView(
                        child: Column(
                          children: [
                            for (int i = 1;
                                i <=
                                    productDetailsController
                                        .minimumQuantityList[0].quantityCount;
                                i++) ...[
                              Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () {
                                    productDetailsController
                                        .selectedIndex.value = i;
                                    selectedQuantity = productDetailsController
                                        .minimumQuantityList[0]
                                        .getQuantityByIndex(i);
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: width * 0.05,
                                      vertical: height * 0.015,
                                    ),
                                    decoration: BoxDecoration(
                                      color: productDetailsController
                                                  .selectedIndex.value ==
                                              i
                                          ? Appcolors.forestGreen
                                          : Colors.transparent,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "${productDetailsController.minimumQuantityList[0].getQuantityByIndex(i)}",
                                          style: TextStyle(
                                            fontSize: width * 0.04,
                                            color: Appcolors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              if (i <
                                  productDetailsController
                                      .minimumQuantityList[0].quantityCount)
                                const Divider(
                                  color: Colors.green,
                                  thickness: 1.0,
                                ),
                            ],
                          ],
                        ),
                      ),
              ),
              const Divider(
                color: Colors.green,
                thickness: 1.0,
              ),
              SizedBox(height: height * 0.01),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Appcolors.pureWhite,
                        side: const BorderSide(color: Appcolors.black),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      child: const Text(
                        "Cancel",
                        style: TextStyle(
                          color: Appcolors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.02),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        cartController.updateCartQuantity(
                            productId, selectedQuantity);
                        onUpdate(selectedQuantity);
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Appcolors.forestGreen,
                        side: const BorderSide(color: Appcolors.forestGreen),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      child: const Text(
                        "Update",
                        style: TextStyle(
                          color: Appcolors.pureWhite,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.01),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:bricksnmix/Controller/AddressController.dart';
import 'package:bricksnmix/Controller/edit_address_contoller.dart';
import 'package:bricksnmix/Custom_Widget/popups/address_delete_popup.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Screens/address/add_address.dart';
import 'package:bricksnmix/Screens/address/edit_address.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SelectAddress extends StatelessWidget {
  const SelectAddress({super.key});

  @override
  Widget build(BuildContext context) {
    final Addresscontroller addresscontroller = Get.put(Addresscontroller());
    final EditAddressController editAddressController =
        Get.put(EditAddressController());

    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Scaffold(
        appBar: AppBar(
          title: Text(
            'Select Address'.tr,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Get.back();
            },
          ),
        ),
        body: Column(
          children: [
            SizedBox(height: height * 0.01),
            InkWell(
              onTap: () {
                Get.to(() => const AddAddress());
              },
              child: Container(
                height: height * 0.08,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Appcolors.pureWhite,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 2,
                      blurRadius: 7,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    SizedBox(width: width * 0.04),
                    const Icon(
                      Icons.add,
                      color: Appcolors.forestGreen,
                    ),
                    SizedBox(width: width * 0.02),
                    Text(
                      "Add a new address".tr,
                      style: TextStyle(
                        color: Appcolors.forestGreen,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: height * 0.01),
            GetBuilder(
              init: Addresscontroller(),
              builder: (controller) {
                return Obx(() {
                  if (controller.getAddressLoading.isTrue) {
                    return const Expanded(
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (controller.addressList.isEmpty) {
                    return Expanded(
                      child: Center(
                        child: Text(
                          "No Address Found".tr,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    );
                  }

                  return Expanded(
                    child: ListView.separated(
                      separatorBuilder: (_, __) => const Divider(),
                      itemCount: controller.addressList.length,
                      itemBuilder: (context, index) {
                        final address = controller.addressList[index];

                        return GestureDetector(
                          onTap: () {
                            addresscontroller.selectAddress(index);
                          },
                          child: Obx(
                            () => Container(
                              width: double.infinity,
                              margin: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 6),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Appcolors.pureWhite,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 2,
                                    blurRadius: 7,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Radio<int>(
                                    value: index,
                                    groupValue: addresscontroller
                                        .selectedAddressIndex.value,
                                    onChanged: (_) {
                                      addresscontroller.selectAddress(index);
                                    },
                                    activeColor: Appcolors.forestGreen,
                                  ),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          address.name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          "${address.houseName}, ${address.city}, ${address.state}, ${address.country}, ${address.pincode}",
                                          style: const TextStyle(fontSize: 14),
                                          softWrap: true,
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          address.landmark,
                                          style: const TextStyle(fontSize: 14),
                                          softWrap: true,
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          address.mobile,
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                      ],
                                    ),
                                  ),
                                  PopupMenuButton(
                                    onSelected: (value) async {
                                      if (value == "edit") {
                                        editAddressController
                                            .getAddressById(address.addressId);
                                        Get.to(() => EditAddress(
                                              addressId: address.addressId,
                                            ));
                                      } else if (value == "Delete") {
                                        showDeleteAddressDialog(
                                            context, address.addressId);
                                      }
                                    },
                                    itemBuilder: (_) => [
                                      PopupMenuItem(
                                        value: "edit",
                                        child: Row(
                                          children: [
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(right: 8.0),
                                              child: Icon(
                                                Icons.edit_note_outlined,
                                              ),
                                            ),
                                            Text('Edit'.tr,
                                                style: TextStyle(fontSize: 15)),
                                          ],
                                        ),
                                      ),
                                      PopupMenuItem(
                                        value: "Delete",
                                        child: Row(
                                          children: [
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(right: 8.0),
                                              child: Icon(Icons.delete),
                                            ),
                                            Text('Delete'.tr,
                                                style: TextStyle(fontSize: 15)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                });
              },
            ),
            SizedBox(height: height * 0.01),
          ],
        ),
        bottomNavigationBar: Obx(() {
          // Hide button if address list is empty
          if (addresscontroller.addressList.isEmpty) {
            return const SizedBox.shrink(); // Empty widget, button hidden
          }

          return Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 60),
            child: ElevatedButton(
              onPressed: addresscontroller.selectDefaultAddressLoading.isTrue
                  ? null
                  : () {
                      final selectedIndex =
                          addresscontroller.selectedAddressIndex.value;
                      if (selectedIndex >= 0 &&
                          selectedIndex <
                              addresscontroller.addressList.length) {
                        final selectedAddressId = addresscontroller
                            .addressList[selectedIndex].addressId;
                        addresscontroller
                            .selectDefaultAddress(selectedAddressId);
                      } else {
                        showFailureSnackbar(
                            'Error'.tr, 'Please select an address first.'.tr);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: Appcolors.forestGreen,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: addresscontroller.selectDefaultAddressLoading.isTrue
                  ? const CircularProgressIndicator()
                  : Text(
                      'Delivery Here'.tr,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Appcolors.pureWhite,
                      ),
                    ),
            ),
          );
        }));
  }
}

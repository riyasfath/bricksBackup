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
        title: const Text(
          'Select Address',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.back();
            // Get.to(
            //   () => const OrderSummary(),
            //   binding: OrderSummaryBinding(),
            // );
          },
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: height * 0.01,
          ),
          InkWell(
            onTap: () {
              Get.to(() => const AddAddress());
            },
            child: Container(
              height: height * 0.08,
              width: width * width,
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
                  SizedBox(
                    width: width * 0.04,
                  ),
                  const Icon(
                    Icons.add,
                    color: Appcolors.forestGreen,
                  ),
                  SizedBox(
                    width: width * 0.02,
                  ),
                  const Text(
                    "Add a new address",
                    style: TextStyle(
                      color: Appcolors.forestGreen,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),
            ),
          ),
          SizedBox(
            height: height * 0.01,
          ),
          GetBuilder(
            init: Addresscontroller(),
            builder: (controller) {
              return Obx(
                () {
                  if (controller.getAddressLoading.isTrue) {
                    return const Expanded(
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  if (controller.addressList.isEmpty) {
                    return const Expanded(
                      child: Center(
                        child: Text(
                          "No Address Found",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  } else {
                    return Expanded(
                      child: ListView.separated(
                        separatorBuilder: (context, index) => const Divider(),
                        itemCount: controller.addressList.length,
                        itemBuilder: (context, index) => GestureDetector(
                          onTap: () {
                            addresscontroller.selectAddress(index);
                          },
                          child: Obx(
                            () => Container(
                              width: width * width,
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Radio<int>(
                                    value: index,
                                    groupValue: addresscontroller
                                        .selectedAddressIndex.value,
                                    onChanged: (value) {
                                      addresscontroller.selectAddress(index);
                                    },
                                    activeColor: Appcolors.forestGreen,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Text(
                                        controller.addressList[index].name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Text(
                                        "${controller.addressList[index].houseName},",
                                        style: const TextStyle(
                                          fontSize: 14,
                                        ),
                                      ),
                                      Text(
                                        "${controller.addressList[index].city},",
                                        style: const TextStyle(
                                          fontSize: 14,
                                        ),
                                      ),
                                      // Text(
                                      //   "${controller.addressList[index].state},",
                                      //   style: const TextStyle(
                                      //     fontSize: 14,
                                      //   ),
                                      // ),
                                      Text(
                                        "${controller.addressList[index].state}, ${controller.addressList[index].country}, ${controller.addressList[index].pincode},",
                                        style: const TextStyle(
                                          fontSize: 14,
                                        ),
                                      ),
                                      Text(
                                        "${controller.addressList[index].landmark},",
                                        style: const TextStyle(
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Text(
                                        "${controller.addressList[index].mobile},",
                                        style: const TextStyle(
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                    ],
                                  ),
                                  PopupMenuButton(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(100),
                                      child: const Icon(
                                        Icons.more_vert,
                                      ),
                                    ),
                                    onSelected: (value) async {
                                      if (value == "edit") {
                                        editAddressController.getAddressById(
                                            controller
                                                .addressList[index].addressId);
                                        Get.to(() => EditAddress(
                                              addressId: controller
                                                  .addressList[index].addressId,
                                            ));
                                      } else if (value == "delete") {
                                        showDeleteAddressDialog(
                                          context,
                                          controller
                                              .addressList[index].addressId,
                                        );
                                      }
                                    },
                                    itemBuilder: (BuildContext context) =>
                                        <PopupMenuEntry>[
                                      const PopupMenuItem(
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
                                            Text(
                                              'Edit',
                                              style: TextStyle(fontSize: 15),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const PopupMenuItem(
                                        value: "delete",
                                        child: Row(
                                          children: [
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(right: 8.0),
                                              child: Icon(Icons.delete),
                                            ),
                                            Text(
                                              'Delete',
                                              style: TextStyle(fontSize: 15),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                },
              );
            },
          ),
          SizedBox(
            height: height * 0.01,
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Obx(
          () => ElevatedButton(
            onPressed: addresscontroller.selectDefaultAddressLoading.isTrue
                ? null
                : () {
                    final selectedIndex =
                        addresscontroller.selectedAddressIndex.value;
                    if (selectedIndex >= 0 &&
                        selectedIndex < addresscontroller.addressList.length) {
                      final selectedAddressId = addresscontroller
                          .addressList[selectedIndex].addressId;
                      addresscontroller.selectDefaultAddress(selectedAddressId);
                    } else {
                      showFailureSnackbar(
                          'Error', 'Please select an address first.');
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
                : const Text(
                    'Delivery Here',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Appcolors.pureWhite,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

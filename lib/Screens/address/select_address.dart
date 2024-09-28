import 'package:bricksnmix/Controller/AddressController.dart';
import 'package:bricksnmix/Screens/address/add_address.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SelectAddress extends StatelessWidget {
  const SelectAddress({super.key});

  @override
  Widget build(BuildContext context) {
    final Addresscontroller addresscontroller = Get.put(Addresscontroller());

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
          Expanded(
            child: ListView.separated(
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Radio<int>(
                          value: index,
                          groupValue:
                              addresscontroller.selectedAddressIndex.value,
                          onChanged: (value) {
                            addresscontroller.selectAddress(index);
                          },
                          activeColor: Appcolors.forestGreen,
                        ),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              "Akkruzz",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              "House No 10,",
                              style: TextStyle(
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              "New Street,",
                              style: TextStyle(
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              "Puthucode, Ernakulam,",
                              style: TextStyle(
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              "Kerala - 646882",
                              style: TextStyle(
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              "9838321200",
                              style: TextStyle(
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                          ],
                        ),
                        PopupMenuButton(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Icon(
                              Icons.more_vert,
                            ),
                          ),
                          onSelected: (value) {
                            if (value == "profile") {
                              // add desired output
                            } else if (value == "settings") {
                              // add desired output
                            } else if (value == "logout") {
                              // add desired output
                            }
                          },
                          itemBuilder: (BuildContext context) =>
                              <PopupMenuEntry>[
                            const PopupMenuItem(
                              value: "edit",
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: Icon(
                                      Icons.edit_note_outlined,
                                    ),
                                  ),
                                  const Text(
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
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: Icon(Icons.delete),
                                  ),
                                  const Text(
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
              separatorBuilder: (context, index) => const Divider(),
              itemCount: 20,
            ),
          ),
          SizedBox(
            height: height * 0.01,
          ),
        ],
      ),
    );
  }
}

import 'package:bricksnmix/Widgets/Base_App_Bar.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';

class UpdateStockScreen extends StatefulWidget {
  const UpdateStockScreen({super.key});

  @override
  State<UpdateStockScreen> createState() => _UpdateStockScreenState();
}

class _UpdateStockScreenState extends State<UpdateStockScreen> {
  final TextEditingController deliverychargeController =
      TextEditingController();
  final TextEditingController stockQuantityController = TextEditingController();

  // This will store the selected stock status
  // String selectedStockStatus = "In Stock";
  List<String> selectedStockStatuses =
      List.generate(5, (index) => "In Stock"); // 5 items

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;

    return Scaffold(
      appBar: BaseAppBar(
        appBar: AppBar(),
        title: const Text(
          "Update Stock",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerResult: false,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Appcolors.headerLineColor,
            height: 1,
            width: double.infinity,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 15,
                top: 10,
                right: 15,
                bottom: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: height * 0.03,
                  ),
                  Expanded(
                    child: ListView.separated(
                      separatorBuilder: (context, index) => Container(
                        height: 20.0,
                        color: Colors.transparent,
                      ),
                      itemCount: 5, // Modify this to change item count
                      itemBuilder: (context, index) {
                        // Determine the size based on the index
                        String size = index % 2 == 0 ? "50 kg" : "25 kg";
                        return Container(
                          padding: const EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                            border: Border.all(color: Appcolors.grey),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: height * 0.12,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    width: 1,
                                    color: Appcolors.grey,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Image.asset(
                                      Assets.orderDummyImg,
                                      width: width * 0.2,
                                      height: height * 0.1,
                                    ),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          "Cement Bags",
                                          style: TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          size, // Use the determined size here
                                          style: const TextStyle(
                                            fontSize: 15,
                                            color: Colors.grey,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(right: 15),
                                      child: Container(
                                        width: 15,
                                        height: 15,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors
                                              .green, // Green color for the circle
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: height * 0.02),
                              const Text(
                                "Quantity in Stock",
                                style: TextStyle(
                                  color: Appcolors.textGrey,
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(height: height * 0.01),
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Appcolors.textfieldColor,
                                ),
                                child: TextFormField(
                                  controller: deliverychargeController,
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    hintText: 'Quantity in Stock',
                                    hintStyle: TextStyle(fontSize: 13),
                                    contentPadding:
                                        EdgeInsets.symmetric(horizontal: 10),
                                  ),
                                ),
                              ),
                              SizedBox(height: height * 0.02),
                              const Text(
                                "Stock Status",
                                style: TextStyle(
                                  color: Appcolors.textGrey,
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(height: height * 0.01),
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Appcolors.textfieldColor,
                                ),
                                child: TextFormField(
                                  controller: stockQuantityController,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    hintText: 'Stock Status',
                                    hintStyle: const TextStyle(fontSize: 13),
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    suffixIcon: DropdownButton<String>(
                                      value: selectedStockStatuses[index],
                                      items: <String>[
                                        'In Stock',
                                        'Out of Stock'
                                      ].map<DropdownMenuItem<String>>(
                                          (String value) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(value),
                                        );
                                      }).toList(),
                                      onChanged: (String? newValue) {
                                        setState(() {
                                          selectedStockStatuses[index] =
                                              newValue!;
                                        });
                                      },
                                      underline:
                                          Container(), // Removes default underline
                                      icon: const Icon(Icons.arrow_drop_down),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: InkWell(
              onTap: () {},
              child: Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Appcolors.forestGreen,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Text(
                    "UPDATE",
                    style: TextStyle(
                      color: Appcolors.pureWhite,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:bricksnmix/Controller/seller/stockController.dart';
import 'package:bricksnmix/Widgets/Base_App_Bar.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpdateStockScreen extends StatefulWidget {
  const UpdateStockScreen({super.key});

  @override
  State<UpdateStockScreen> createState() => _UpdateStockScreenState();
}

class _UpdateStockScreenState extends State<UpdateStockScreen> {
  String SERVER_URL = ApiConfig.baseUrl;
  final StockController stockController = Get.put(StockController());
  List<TextEditingController> stockQuantityControllers = [];
  List<String> selectedStockStatuses = [];

  @override
  void initState() {
    super.initState();
    // Initialize stock status with a default value for each item
    selectedStockStatuses =
        List.generate(stockController.stockList.length, (index) => 'In Stock');
  }

  // Method to initialize TextEditingControllers for stock quantities
  void initializeControllers() {
    // Initialize controllers only if they are not already initialized and stockList is loaded
    if (stockQuantityControllers.isEmpty &&
        stockController.stockList.isNotEmpty) {
      for (var i = 0; i < stockController.stockList.length; i++) {
        stockQuantityControllers.add(TextEditingController(
          text: stockController.stockList[i].stock.toString(),
        ));

        selectedStockStatuses.add(stockController.stockList[i].stockStatus ? "In Stock" : "Out Of Stock");
      }
    }
  }

  @override
  void dispose() {
    // Dispose all controllers when the widget is disposed
    for (var controller in stockQuantityControllers) {
      controller.dispose();
    }
    super.dispose();
  }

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
      body: RefreshIndicator(
        onRefresh: () async {
          await stockController.fetchStock();
        },
        child: GetBuilder<StockController>(
          init: StockController(),
          builder: (controller) {
            return Obx(() {
              if (controller.isLoading.isTrue) {
                return const Center(child: CircularProgressIndicator());
              }
        
              // Initialize controllers after stock list is loaded
              initializeControllers();
        
              return Column(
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
                          SizedBox(height: height * 0.03),
                          Expanded(
                            child: ListView.separated(
                              separatorBuilder: (context, index) => Container(
                                  height: 20.0, color: Colors.transparent),
                              itemCount: controller.stockList.length,
                              itemBuilder: (context, index) {
                                // Ensure stockQuantityControllers are initialized before access
                                if (index >= stockQuantityControllers.length) {
                                  return const SizedBox
                                      .shrink(); // Handle case where controller isn't ready
                                }
        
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
                                        padding: const EdgeInsets.all(6),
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
                                            Center(
                                              child: SizedBox(
                                                height: height * 0.1,
                                                width: width * 0.14,
                                                child: controller.stockList[index]
                                                                .image !=
                                                            null &&
                                                        Uri.tryParse(controller
                                                                    .stockList[
                                                                        index]
                                                                    .image!)
                                                                ?.isAbsolute ==
                                                            false
                                                    ? Image.network(
                                                        '$SERVER_URL${controller.stockList[index].image}',
                                                        fit: BoxFit.cover,
                                                        errorBuilder: (context,
                                                                error,
                                                                stackTrace) =>
                                                            Image.asset(Assets
                                                                .noImageAvailable),
                                                      )
                                                    : Image.asset(
                                                        Assets.noImageAvailable,
                                                      ),
                                              ),
                                            ),
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  controller
                                                      .stockList[index].name,
                                                  style: const TextStyle(
                                                    fontSize: 17,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                Text(
                                                  size,
                                                  style: const TextStyle(
                                                    fontSize: 15,
                                                    color: Colors.grey,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 15),
                                              child: Container(
                                                width: 15,
                                                height: 15,
                                                decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Appcolors.forestGreen,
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
                                          controller:
                                              stockQuantityControllers[index],
                                          decoration: InputDecoration(
                                            border: InputBorder.none,
                                            hintText: controller
                                                .stockList[index].stock
                                                .toString(),
                                            hintStyle:
                                                const TextStyle(fontSize: 13),
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                    horizontal: 10),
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
                                        child: DropdownButton<String>(
                                          value: selectedStockStatuses[index],
                                          items: <String>['In Stock', 'Out Of Stock']
                                              .map<DropdownMenuItem<String>>(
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
                                          underline: Container(),
                                          icon: const Icon(
                                            Icons.arrow_drop_down,
                                          ),
                                        ),
                                      ),
        
        
                                      Padding(
                                        padding: const EdgeInsets.all(15),
                                        child: InkWell(
                                          onTap: () {
                                            controller.updateStock(
                                              controller.stockList[index].id,
                                              int.parse(
                                                  stockQuantityControllers[index]
                                                      .text),
                                              index,
                                              selectedStockStatuses[index]
                                            );
                                          },
                                          child: Container(
                                            height: 50,
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: Appcolors.forestGreen,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Center(
                                              child: Obx(
                                                () => controller.isUpdatingList[index]
                                                    ? const Center(
                                                        child:
                                                            CircularProgressIndicator(),
                                                      )
                                                    : const Text(
                                                        "UPDATE",
                                                        style: TextStyle(
                                                          color:
                                                              Appcolors.pureWhite,
                                                          fontSize: 15,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                              ),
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
                ],
              );
            });
          },
        ),
      ),
    );
  }
}

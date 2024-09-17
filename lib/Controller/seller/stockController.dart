import 'package:bricksnmix/domain/sellerProductModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/services/seller_services.dart';
import 'package:get/get.dart';

class StockController extends GetxController {
  var errorMessage = ''.obs;
  var stockList = <SellerProductModel>[].obs;
  RxBool isLoading = false.obs;
  RxBool isUpdating = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchStock();
  }

  void fetchStock() async {
    try {
      isLoading(true);
      List<SellerProductModel> stock = await SellerServices.getSellerProduct();

      if (stock != null && stock.isNotEmpty) {
        stockList.value = stock;
        print(stockList[5].stockStatus);
      }
    } catch (e) {
      errorMessage.value = 'An unexpected error occurred';
      print(e);
    } finally {
      update();
      isLoading(false);
    }
  }

  void updateStock(
    int prodId,
    int stockQty,
    int index,
    String selectedStockStatuses,
  ) async {
    bool stockStatus = selectedStockStatuses == 'In Stock' ? true : false;

    final token = await getToken();

    if (token == null) {
      print('No token found');
      return;
    }

    try {
      isUpdating(true);

      var result = await SellerServices.updateProductStock(
        prodId,
        stockQty,
        stockStatus,
      );

      if (result == null) {
        int index = stockList.indexWhere((item) => item.id == prodId);
        if (index != -1) {
          stockList[index].stock = stockQty;
          // stockList[index].stockStatus = stockStatus;

          stockList.refresh();

          Get.snackbar(
            'Success',
            'Stock Updated Successfully',
            backgroundColor: Appcolors.forestGreen,
            colorText: Appcolors.white,
          );
        }
      } else {
        Get.snackbar(
          'Error',
          'failed to update',
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'failed to update',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      update();
      isUpdating(false);
    }
  }
}

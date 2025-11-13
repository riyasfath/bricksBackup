import 'package:bricksnmix/domain/sellerProductModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/services/seller_product_services.dart';
import 'package:bricksnmix/services/seller_services.dart';
import 'package:get/get.dart';

class StockController extends GetxController {
  var errorMessage = ''.obs;
  var stockList = <SellerProductModel>[].obs;
  RxBool isLoading = false.obs;
  var isUpdatingList = <bool>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchStock();
  }

  Future<void> fetchStock() async {
    try {
      isLoading(true);
      List<SellerProductModel> stock = await SellerProductServices.getSellerProduct();

      if (stock.isNotEmpty) {
        stockList.value = stock ?? [];
        isUpdatingList.assignAll(List.filled(stockList.length, false));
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
    if (index < 0 || index >= stockList.length) {
      print('Invalid index for updating stock');
      return;
    }

    bool stockStatus = selectedStockStatuses == 'In Stock' ? true : false;

    final token = await getToken();

    if (token == null) {
      print('No token found');
      return;
    }

    try {
      isUpdatingList[index] = true;

      var result = await SellerServices.updateProductStock(
        prodId,
        stockQty,
        stockStatus,
      );

      if (result == null) {
        int stockIndex = stockList.indexWhere((item) => item.id == prodId);
        if (stockIndex != -1) {
          stockList[stockIndex].stock = stockQty;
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
      isUpdatingList[index] = false;
    }
  }
}

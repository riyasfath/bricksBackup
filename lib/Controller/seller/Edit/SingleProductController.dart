import 'package:bricksnmix/domain/sellerProductModel.dart';
import 'package:bricksnmix/services/seller_product_services.dart';
import 'package:get/get.dart';

class SingleProductController extends GetxController {
  var isLoading = false.obs;
  var product = Rx<SellerProductModel?>(null);
  var errorMessage = ''.obs;

  Future<void> fetchProductDetails(int productId) async {
    isLoading.value = true;

    try {
      List<SellerProductModel> productsList =
          await SellerProductServices.getSingleProductDetails(productId);

      if (productsList.isNotEmpty) {
        product.value = productsList.first;
      } else {
        errorMessage.value = 'No product found';
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}

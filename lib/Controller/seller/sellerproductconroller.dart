import 'package:bricksnmix/domain/sellerProductModel.dart';
import 'package:get/get.dart';

import 'package:bricksnmix/services/seller_services.dart';

class SellerProductController extends GetxController {
  var products = <SellerProductModel>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  void fetchProducts() async {
    try {
      isLoading(true);
      List<SellerProductModel> fetchedProducts =
          await SellerServices.getProducts();

      if (fetchedProducts.isEmpty) {
        print("empty product");
      }

      products.assignAll(fetchedProducts);
    } catch (e) {
      print('Error fetching products: $e');
    } finally {
      isLoading(false);
    }
  }
}

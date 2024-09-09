import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:get/get.dart';

class FastmovingItemsController extends GetxController {
  RxBool isLoading = false.obs;
  var productList = <ProductModel>[].obs;

  @override
  void onInit() {
    getAllProducts();
    super.onInit();
  }

  void getAllProducts() async {
    try {
      isLoading(true);
      List<ProductModel> products = await HomeServices.getFastMovingProducts();

      if (products != null && products.isNotEmpty) {
        productList.value = products;

      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }
}

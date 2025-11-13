import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/domain/trendingBrandModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:get/get.dart';

class TrendingBrandController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isBrandLoading = false.obs;
  var productList = <TrendingBrandModel>[].obs;
  var brandProductsList = <ProductModel>[].obs;

  @override
  void onInit() {
    getTrendingBrands();
    super.onInit();
  }

  void getTrendingBrands() async {
    try {
      isLoading(true);
      List<TrendingBrandModel> products = await HomeServices.getBrands();

      if (products.isNotEmpty) {
        productList.value = products;
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }

  Future<void> getProductByBrandId(brandId) async {
    try {
      isBrandLoading(true);
      List<ProductModel> products =
          await HomeServices.getProductByBrandId(brandId);

      if (products.isNotEmpty) {
        brandProductsList.value = products;
      } else {
        brandProductsList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      isBrandLoading(false);
    }
  }
}

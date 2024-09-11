import 'package:bricksnmix/domain/trendingBrandModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:get/get.dart';

class TrendingBrandController extends GetxController {
  RxBool isLoading = false.obs;
  var productList = <TrendingBrandModel>[].obs;

  @override
  void onInit() {
    getTrendingBrands();
    super.onInit();
  }

  void getTrendingBrands() async {
    try {
      isLoading(true);
      List<TrendingBrandModel> products = await HomeServices.getBrands();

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

import 'package:bricksnmix/domain/bannerModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:get/get.dart';

class BannerController extends GetxController {
  RxBool isLoading = false.obs;
  var productList = <BannerModel>[].obs;

  @override
  void onInit() {
    getAllBanners();
    super.onInit();
  }

  void getAllBanners() async {
    try {
      isLoading(true);
      List<BannerModel> products = await HomeServices.getBanner();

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

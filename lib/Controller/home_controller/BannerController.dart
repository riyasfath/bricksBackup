import 'package:bricksnmix/domain/bannerModel.dart';
import 'package:bricksnmix/domain/bannerProductModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:get/get.dart';

class BannerController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isCategoryBannerLoading = false.obs;
  RxBool isBannerProductLoading = false.obs;
  var productList = <BannerModel>[].obs;
  var categoryBannerList = <BannerModel>[].obs;
  var bannerProductList = <BannerProductModel>[].obs;

  @override
  void onInit() {
    getAllBanners();
    getAllCategoryBanners();
    super.onInit();
  }

  void getAllBanners() async {
    try {
      isLoading(true);
      List<BannerModel> products = await HomeServices.getBanner();

      if (products.isNotEmpty) {
        productList.value = products;
      } 
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }

  void getAllCategoryBanners() async {
    try {
      isCategoryBannerLoading(true);
      List<BannerModel> banners = await HomeServices.getAllCategoryBanners();

      if (banners.isNotEmpty) {
        categoryBannerList.value = banners;
      }
    } catch (e) {
      print(e);
    } finally {
      isCategoryBannerLoading(false);
    }
  }

  void getProductWithBanner(bannerId) async {
    try {
      isBannerProductLoading(true);
      List<BannerProductModel> products =
          await HomeServices.getBannerProduct(bannerId);

      if (products.isNotEmpty) {
        bannerProductList.value = products;
      }
    } catch (e) {
      print(e);
    } finally {
      isBannerProductLoading(false);
    }
  }
}

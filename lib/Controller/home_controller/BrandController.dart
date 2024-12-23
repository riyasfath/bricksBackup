import 'package:bricksnmix/domain/brandModel.dart';
import 'package:bricksnmix/domain/brandProductModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:get/get.dart';

class Brandcontroller extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isbrandProductLoading = false.obs;
  var brandsListList = <BrandModel>[].obs;
  var brandProductList = <BrandProductModel>[].obs;

  @override
  void onInit() {
    getAllBrands();
    super.onInit();
  }

  void getAllBrands() async {
    try {
      isLoading(true);
      List<BrandModel> brands = await HomeServices.getbrands();

      if (brands.isNotEmpty) {
        brandsListList.value = brands;
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }

  void getProductWithBrand(brandId) async {
    try {
      isbrandProductLoading(true);
      List<BrandProductModel> products =
          await HomeServices.getBrandProduct(brandId);

      if (products.isNotEmpty) {
        brandProductList.value = products;
      }
    } catch (e) {
      print(e);
    } finally {
      isbrandProductLoading(false);
    }
  }
}

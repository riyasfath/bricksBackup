import 'package:bricksnmix/domain/brandModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:get/get.dart';

class Brandcontroller extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isbrandProductLoading = false.obs;
  var brandsListList = <BrandModel>[].obs;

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
}

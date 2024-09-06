import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/home_services.dart';
import 'package:get/get.dart';

class ProductDetailsController extends GetxController {
  var cartCount = 1.obs;
  RxBool isLoading = false.obs;
  var productList = <ProductModel>[].obs;
  RxBool isFavourite = false.obs;

  void changeStatus() {
    isFavourite.value = !isFavourite.value;
  }

  void increaseCount() {
    cartCount++;
  }

  void decreaseCount() {
    cartCount > 1 ? cartCount-- : null;
  }

  void getSingleProduct(prodId) async {
    
    try {
      isLoading(true);
      List<ProductModel> products = await HomeServices.getSingleProduct(prodId);
      print("----------- response--------");
      print(products);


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

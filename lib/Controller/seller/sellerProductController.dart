import 'package:bricksnmix/Screens/Seller/product_page.dart';
import 'package:bricksnmix/domain/sellerProductModel.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/services/seller_product_services.dart';
import 'package:get/get.dart';

class SellerProductController extends GetxController {
  var products = <SellerProductModel>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading(true);
      List<SellerProductModel> fetchedProducts =
          await SellerProductServices.getProducts();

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

  Future<void> deleteProduct(productId) async {
    final token = await getToken();

    if (token == null) {
      print('No token found');
      return;
    }
    try {
      var result = await SellerProductServices.deleteProductById(productId);

      print("the result after deleting the product");
      print("result ==> $result");

      if (result == null) {
        Get.snackbar(
          'Success',
          'Product Deleted Successfully',
          backgroundColor: Appcolors.forestGreen,
          colorText: Appcolors.white,
        );
        fetchProducts();
      } else {
        Get.snackbar(
          'Error',
          'failed to Delete',
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'failed to Delete',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    }
  }
}

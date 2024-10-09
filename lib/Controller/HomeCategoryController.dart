import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/category_services.dart';
import 'package:get/get.dart';
import 'package:bricksnmix/domain/homecategoryModel.dart';

class HomeCategoryController extends GetxController {
  var categories = <HomeCategoryModel>[].obs;
  var isLoading = false.obs;
  var isProductLoading = false.obs;
  var errorMessage = ''.obs;
  var productList = <ProductModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  void fetchCategories() async {
    try {
      isLoading(true);
      var fetchedCategories = await CategoryService.fetchCategories();
      if (fetchedCategories.isNotEmpty) {
        categories.assignAll(fetchedCategories);
      } else {
        errorMessage('No categories found');
      }
    } catch (e) {
      errorMessage('Error fetching categories: $e');
    } finally {
      isLoading(false);
    }
  }

  Future<void> getSingleCategory(categoryId) async {
    try {
      isProductLoading(true);

      List<ProductModel> products =
          await CategoryService.getSingleCategory(categoryId);
      if (products != null && products.isNotEmpty) {
        productList.value = products;
      } else {
        productList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      isProductLoading(false);
      update();
    }
  }
}

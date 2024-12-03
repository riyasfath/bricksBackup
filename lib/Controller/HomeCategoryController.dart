import 'package:bricksnmix/Controller/LoginController.dart';
import 'package:bricksnmix/domain/homeSubCategoryModel.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/category_services.dart';
import 'package:get/get.dart';
import 'package:bricksnmix/domain/homecategoryModel.dart';

class HomeCategoryController extends GetxController {
  var categories = <HomeCategoryModel>[].obs;
  var subCategoriesList = <HomeSubcategoryModel>[].obs;
  var isLoading = false.obs;
  var subCategoryLoading = false.obs;
  var isProductLoading = false.obs;
  var errorMessage = ''.obs;
  var productList = <ProductModel>[].obs;
  final LoginController loginController = Get.find();

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchSubCategories();
  }

  void fetchSubCategories() async {
    try {
      subCategoryLoading(true);
      var fetchedSubCategories = await CategoryService.fetchSubCategories();
      if (fetchedSubCategories.isNotEmpty) {
        subCategoriesList.assignAll(fetchedSubCategories);
      } else {
        errorMessage('No sub categories found');
      }
    } catch (e) {
      errorMessage('Error fetching sub categories: $e');
    } finally {
      subCategoryLoading(false);
    }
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
          await CategoryService.getSingleCategory(categoryId, loginController);
      if (products.isNotEmpty) {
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

  Future<void> getSingleSubCategory(categoryId) async {
    try {
      isProductLoading(true);

      List<ProductModel> products =
          await CategoryService.getSingleSubCategory(categoryId);
      if (products.isNotEmpty) {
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

  void sortProducts(int filterIndex) {
    switch (filterIndex) {
      case 0: // "Top Rated"
        productList.sort((a, b) =>
            (b.productRating ?? 0.0).compareTo(a.productRating ?? 0.0));
        break;
      case 1: // "Offers"
        productList.sort(
            (a, b) => (b.offerPercent ?? 0).compareTo(a.offerPercent ?? 0));
        break;
      case 2: // "Price: Low"
        productList.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 3: // "Price: High"
        productList.sort((a, b) => b.price.compareTo(a.price));
        break;
      default:
        break;
    }
    update();
  }
}

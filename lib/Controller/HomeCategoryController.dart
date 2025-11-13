import 'package:bricksnmix/Controller/auth_controllers/AuthController.dart';
import 'package:bricksnmix/domain/homeSubCategoryModel.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/services/category_services.dart';
import 'package:get/get.dart';
import 'package:bricksnmix/domain/homecategoryModel.dart';

class HomeCategoryController extends GetxController {
  var categories = <HomeCategoryModel>[].obs;
  var subCategoriesList = <HomeSubcategoryModel>[].obs;
  var subCategorywithCategoryList = <HomeSubcategoryModel>[].obs;
  var isLoading = false.obs;
  var subCategoryLoading = false.obs;
  var isProductLoading = false.obs;
  var isSubcategoryWithCategoryLoading = false.obs;
  var isAllProductLoading = false.obs;
  var errorMessage = ''.obs;
  var productList = <ProductModel>[].obs;
  var subCategoriesProductList = <ProductModel>[].obs;
  var singleCategoryList = <HomeCategoryModel>[].obs;
  var isSingleCategoryLoading = false.obs;
  var categoryProductList = <ProductModel>[].obs;
  final AuthController authController = Get.put(AuthController());

  var selectedIndex = (-1).obs;
  var selectedSubCatIndex = (-1).obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchSubCategories();
  }

  Future<void> fetchSubCategoriesWithCategory(int categoryId) async {
    try {
      isSubcategoryWithCategoryLoading(true);
      var fetchedSubCategories =
          await CategoryService.fetchSubCategorywithCategoryId(categoryId);

      if (fetchedSubCategories.isNotEmpty) {
        subCategorywithCategoryList.assignAll(fetchedSubCategories);
      } else {
        subCategorywithCategoryList.clear();
      }
    } catch (e) {
      errorMessage('Error fetching sub categories with Category id: $e');
    } finally {
      isSubcategoryWithCategoryLoading(false);
    }
  }

  void fetchSubCategories() async {
    try {
      subCategoryLoading(true);
      var fetchedSubCategories = await CategoryService.fetchSubCategories();
      if (fetchedSubCategories.isNotEmpty) {
        subCategoriesList.assignAll(fetchedSubCategories);
      } else {
        subCategoriesList.clear();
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
        categories.value = fetchedCategories;
      } else {
        categories.clear();
      }
    } catch (e) {
      errorMessage('Error fetching categories: $e');
    } finally {
      isLoading(false);
      update();
    }
  }

  Future<void> getSingleCategory(categoryId) async {
    try {
      isProductLoading(true);

      List<ProductModel> products =
          await CategoryService.getSingleCategory(categoryId, authController);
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

  Future<void> getProductsUsingSubcategoryId(subCategoryId) async {
    try {
      isAllProductLoading(true);
      List<ProductModel> products =
          await CategoryService.getSubCategoryProducts(subCategoryId);

      if (products.isNotEmpty) {
        subCategoriesProductList.value = products;
      } else {
        categoryProductList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      isAllProductLoading(false);
      subCategoriesProductList.refresh();
      update();
    }
  }

  Future<void> getAllProducts() async {
    try {
      isAllProductLoading(true);

      List<ProductModel> products =
          await CategoryService.getAllProducts();
      if (products.isNotEmpty) {
        productList.value = products;
      } else {
        productList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      isAllProductLoading(false);
      update();
    }
  }

  Future<void> getProductsUsingCategoryId(categoryId) async {
    try {
      isProductLoading(true);
      List<ProductModel> products =
          await CategoryService.getCategoryProducts(categoryId);

      if (products.isNotEmpty) {
        categoryProductList.value = products;
      } else {
        categoryProductList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      isProductLoading(false);
      categoryProductList.refresh();
      update();
    }
  }
}

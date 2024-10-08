import 'package:bricksnmix/services/category_services.dart';
import 'package:get/get.dart';
import 'package:bricksnmix/domain/homecategoryModel.dart';

class HomeCategoryController extends GetxController {
  var categories = <HomeCategoryModel>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;
  var categoryList = <HomeCategoryModel>[].obs;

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

  Future<void> getSingleCategory(int categoryId) async {
    try {
      isLoading(true);
      List<HomeCategoryModel> categories =
          await CategoryService.getSingleCategory(categoryId);

      if (categories != null && categories.isNotEmpty) {
        categoryList.value = categories;
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }
}

import 'package:bricksnmix/services/user_services.dart';
import 'package:get/get.dart';

class CategoriesController extends GetxController {
  var categories = <String>[].obs;
  var selectedCategory = ''.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  void fetchCategories() async {
    try {
      var result = await UserService.getCategories();
      if (result != null) {
        categories.assignAll(result);
        errorMessage.value = ''; // Clear any previous errors
      } else {
        errorMessage.value = 'Failed to load categories';
      }
    } catch (e) {
      errorMessage.value = 'An unexpected error occurred';
      print(e);
    }
  }
}

class SubcategoriesController extends GetxController {
  var subcategories = <String>[].obs;
  var selectedSubcategory = ''.obs;
  var errorMessage = ''.obs;

  void fetchSubcategories(String category) async {
    try {
      var result = await UserService.getSubcategories(category);
      if (result != null) {
        subcategories.assignAll(result);
        errorMessage.value = ''; // Clear any previous errors
      } else {
        errorMessage.value = 'Failed to load subcategories';
      }
    } catch (e) {
      errorMessage.value = 'An unexpected error occurred';
      print(e);
    }
  }
}

import 'package:bricksnmix/domain/categoryModel.dart';
import 'package:bricksnmix/services/seller_services.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:get/get.dart';

class CategoriesController extends GetxController {
  var categories = <String>[].obs;
  // var selectedCategory = ''.obs;
  var selectedCategory = Rx<CategoryModel?>(null); 
  var errorMessage = ''.obs;
  var categoryList = <CategoryModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  void fetchCategories() async {
    try {
      isLoading(true);
      print("---------------- categories api called --------");
      List<CategoryModel> categories = await SellerServices.getCategories();

      if (categories != null && categories.isNotEmpty) {
        categoryList.value = categories;
      }
    } catch (e) {
      errorMessage.value = 'An unexpected error occurred';
      print(e);
    } finally {
      isLoading(false);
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

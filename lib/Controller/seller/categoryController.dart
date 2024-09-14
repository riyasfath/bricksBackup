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

  // Method to set the selected category
  void setSelectedCategory(CategoryModel category) {
    selectedCategory.value = category;
  }
}

import 'package:bricksnmix/Controller/seller/SubCategoryController.dart';
import 'package:bricksnmix/domain/categoryModel.dart';
import 'package:bricksnmix/services/seller_services.dart';
import 'package:get/get.dart';

class CategoriesController extends GetxController {
  var categories = <String>[].obs;
  var selectedCategory = Rx<CategoryModel?>(null);
  var errorMessage = ''.obs;
  var categoryList = <CategoryModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    print("---------- oninit function calle d09");
    super.onInit();
    fetchCategories();
  }

  void fetchCategories() async {
    try {
      isLoading(true);
      // Fetch categories from SellerServices
      List<CategoryModel> categories = await SellerServices.getCategories();

      if (categories.isNotEmpty) {
        categoryList.value = categories;
      } else {
        errorMessage.value = 'No categories found';
      }
    } catch (e) {
      errorMessage.value = 'Failed to load categories';
      print(e);
    } finally {
      isLoading(false);
    }
  }

  // Set selected category and trigger subcategory fetching
  void setSelectedCategory(CategoryModel category) {
    selectedCategory.value = category;
    // You can use Get.put or Get.find to access SubcategoriesController if needed
    Get.find<SubcategoriesController>().fetchSubcategories(category.id);
  }
}

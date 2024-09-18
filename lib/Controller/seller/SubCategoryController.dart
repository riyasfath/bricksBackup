import 'package:bricksnmix/domain/SubCategoryModel.dart';
import 'package:bricksnmix/domain/categoryModel.dart';
import 'package:bricksnmix/services/seller_services.dart';
import 'package:get/get.dart';

class SubcategoriesController extends GetxController {
  var errorMessage = ''.obs;
  var subcategoryList = <SubCategoryModel>[].obs; // Holds subcategories
  RxBool isLoading = false.obs;

  get selectedSubcategory => null;

  void fetchSubcategories(int categoryId) async {
    try {
      subcategoryList.clear(); // Clear previous subcategories
      isLoading(true);

      // Fetch subcategories from SellerServices
      List<SubCategoryModel> subcategories =
          await SellerServices.getSubcategories(categoryId);

      if (subcategories.isNotEmpty) {
        subcategoryList.value = subcategories;
      } else {
        errorMessage.value = 'No subcategories available for this category';
      }
    } catch (e) {
      errorMessage.value = 'An error occurred while loading subcategories';
      print(e);
    } finally {
      isLoading(false);
    }
  }
}

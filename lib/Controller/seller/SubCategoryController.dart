import 'package:bricksnmix/domain/SubCategoryModel.dart';
import 'package:bricksnmix/domain/categoryModel.dart';
import 'package:bricksnmix/services/seller_services.dart';
import 'package:get/get.dart';

class SubcategoriesController extends GetxController {
  var errorMessage = ''.obs;
  var subcategoryList = <SubCategoryModel>[].obs; // Holds subcategories
  RxBool isLoading = false.obs;

  void fetchSubcategories(int categoryId) async {
    try {
      subcategoryList.clear();
      isLoading(true);

      // Fetch subcategories from the service
      List<SubCategoryModel> subcategories =
          await SellerServices.getSubcategories(categoryId);

      if (subcategories.isNotEmpty) {
        subcategoryList.value = subcategories;
      } else {
        errorMessage.value = 'No subcategories found';
      }
    } catch (e) {
      errorMessage.value = 'An unexpected error occurred';
      print(e);
    } finally {
      isLoading(false);
    }
  }
}

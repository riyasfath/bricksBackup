import 'package:bricksnmix/domain/SubCategoryModel.dart';
import 'package:bricksnmix/services/seller_services.dart';
import 'package:get/get.dart';

class SubcategoriesController extends GetxController {
  var subcategories = <String>[].obs;
  //var selectedSubcategory = Rx<Subcategorymodel?>(null);
  var errorMessage = ''.obs;
  var subcategoryList = <Subcategorymodel>[].obs;
  RxBool isLoading = false.obs;

  void fetchSubcategories(int categoryId) async {
    try {
      isLoading(true);
      print("---------------- subcategories api called --------");
      List<Subcategorymodel> subcategories =
          await SellerServices.getSubcategories(categoryId);

      if (subcategories != null && subcategories.isNotEmpty) {
        subcategoryList.value = subcategories;
      }
    } catch (e) {
      errorMessage.value = 'An unexpected error occurred';
      print(e);
    } finally {
      isLoading(false);
    }
  }
}

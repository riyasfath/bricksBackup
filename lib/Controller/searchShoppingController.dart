import 'package:bricksnmix/domain/searchModel.dart';
import 'package:bricksnmix/services/search_services.dart';
import 'package:get/get.dart';

class SearchShoppingController extends GetxController {
  var categories = <SearchModel>[].obs; // List of categories
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> searchShoppingCategories(String query) async {
    isLoading.value = true;

    try {
      final response = await SearchService.searchShoppingCategories(query);
      categories.value = response;
      errorMessage.value = '';
    } catch (error) {
      errorMessage.value = 'Failed to fetch categories: $error';
    } finally {
      isLoading.value = false;
    }
  }

  // Future<void> getSingleCategory(int id) async {
  //   // Handle logic to fetch a single category by its ID if needed
  // }
}

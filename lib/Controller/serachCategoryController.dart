import 'package:bricksnmix/domain/searchModel.dart';
import 'package:bricksnmix/services/search_services.dart';
import 'package:get/get.dart';

class CategorySearchController extends GetxController {
  var categories = <SearchModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> searchCategories(String query) async {
    // isLoading.value = true;
    if (query.isEmpty) {
      categories.clear();
      return;
    }

    try {
      final response = await SearchService.searchCategories(query);
      categories.value = response;
      errorMessage.value = '';
    } catch (error) {
      errorMessage.value = 'Failed to fetch categories: $error';
    } finally {
      isLoading.value = false;
    }
  }
}

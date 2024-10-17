import 'package:bricksnmix/services/search_services.dart';
import 'package:get/get.dart';
import 'package:bricksnmix/domain/searchModel.dart';

class HomeSearchController extends GetxController {
  var products = <SearchModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      products.clear(); // Clear results if the query is empty
      return;
    }

    isLoading.value = true;

    try {
      final response = await SearchService.searchProducts(query);
      products.value = response;
      errorMessage.value = ''; // Clear error message
    } catch (error) {
      errorMessage.value = 'Failed to fetch products: $error';
    } finally {
      isLoading.value = false;
    }
  }
}

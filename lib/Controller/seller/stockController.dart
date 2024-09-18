import 'package:bricksnmix/domain/categoryModel.dart';
import 'package:bricksnmix/domain/sellerProductModel.dart';
import 'package:bricksnmix/services/seller_services.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:get/get.dart';

class StockController extends GetxController {
  // var stock = <String>[].obs;
  // var selectedCategory = ''.obs;
  //var selectedCategory = Rx<CategoryModel?>(null);
  var errorMessage = ''.obs;
  var stockList = <SellerProductModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchStock();
  }

  void  fetchStock() async {
    try {
      isLoading(true);
      List<SellerProductModel> stock = await SellerServices.getSellerProduct();

      if (stock != null && stock.isNotEmpty) {
        stockList.value = stock;
      }
    } catch (e) {
      errorMessage.value = 'An unexpected error occurred';
      print(e);
    } finally {
      isLoading(false);
    }
  }

//   // Method to set the selected category
//   void setSelectedCategory(CategoryModel category) {
//     selectedCategory.value = category;
//   }
 }
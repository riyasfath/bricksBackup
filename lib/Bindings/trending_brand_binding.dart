import 'package:bricksnmix/Controller/home_controller/TrendingBrandController.dart';
import 'package:get/get.dart';

class TrendingBrandBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TrendingBrandController(), fenix: true);
  }
}

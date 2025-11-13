import 'package:bricksnmix/Controller/OrderSummaryController.dart';
import 'package:get/get.dart';

class OrderSummaryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderSummaryController>(() => OrderSummaryController());
  }
}

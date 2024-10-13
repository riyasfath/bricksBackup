import 'package:bricksnmix/domain/orderModel.dart';
import 'package:bricksnmix/services/order_services.dart';
import 'package:get/get.dart';

class OrderController extends GetxController {
  var allOrderList = <OrdersModel>[].obs;
  var pendingOrderList = <OrdersModel>[].obs;
  var deliveredOrderList = <OrdersModel>[].obs;
  RxBool isLoading = false.obs;
  RxBool isPendingLoading = false.obs;
  RxBool isDeliveredLoading = false.obs;

  @override
  void onInit() {
    getAllOrders();
    super.onInit();
  }

  Future<void> getAllOrders() async {
    try {
      isLoading(true);
      List<OrdersModel> orderItems = await OrderServices.getAllOrder();
      if (orderItems != null && orderItems.isNotEmpty) {
        allOrderList.value = orderItems;
      } else {
        allOrderList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }

  Future<void> getPendingOrders() async {
    try {
      isPendingLoading(true);
      List<OrdersModel> pedndingOrderItems =
          await OrderServices.getPendingOrder();
      if (pedndingOrderItems != null && pedndingOrderItems.isNotEmpty) {
        pendingOrderList.value = pedndingOrderItems;
      } else {
        pendingOrderList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      isPendingLoading(false);
    }
  }

  Future<void> getDeliveredOrders() async {
    try {
      isDeliveredLoading(true);
      List<OrdersModel> deliveredOrderItems =
          await OrderServices.getDeliveredOrder();
      if (deliveredOrderItems != null && deliveredOrderItems.isNotEmpty) {
        deliveredOrderList.value = deliveredOrderItems;
      } else {
        deliveredOrderList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      isDeliveredLoading(false);
    }
  }
}

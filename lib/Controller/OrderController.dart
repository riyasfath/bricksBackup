import 'package:bricksnmix/domain/orderModel.dart';
import 'package:bricksnmix/services/order_services.dart';
import 'package:get/get.dart';

class OrderController extends GetxController {
  var allOrderList = <OrdersModel>[].obs;
  var pendingOrderList = <OrdersModel>[].obs;
  var deliveredOrderList = <OrdersModel>[].obs;
  var selectedOrder = Rxn<OrdersModel>();
  RxBool isLoading = false.obs;
  RxBool isPendingLoading = false.obs;
  RxBool isDeliveredLoading = false.obs;
  RxBool isOrderLoading = false.obs;

  @override
  void onInit() {
    getAllOrders();
    super.onInit();
  }

  Future<void> getAllOrders() async {
    try {
      isLoading(true);
      List<OrdersModel> orderItems = await OrderServices.getAllOrder();
      if (orderItems.isNotEmpty) {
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
      List<OrdersModel> pendingOrderItems =
          await OrderServices.getPendingOrder();
      if (pendingOrderItems.isNotEmpty) {
        pendingOrderList.value = pendingOrderItems;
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
      if (deliveredOrderItems.isNotEmpty) {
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

  // Fetch order by ID
  Future<void> getOrderById(int orderId) async {
    try {
      isOrderLoading(true);
      OrdersModel? order = await OrderServices.getOrderById(orderId);
      if (order != null) {
        selectedOrder.value = order;
      } else {
        selectedOrder.value = null;
      }
    } catch (e) {
      print('Error fetching order by ID: $e');
      selectedOrder.value = null;
    } finally {
      isOrderLoading(false);
    }
  }
}

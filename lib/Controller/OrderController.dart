import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/success_snackbar.dart';
import 'package:bricksnmix/domain/orderModel.dart';
import 'package:bricksnmix/services/order_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderController extends GetxController {
  var allOrderList = <OrdersModel>[].obs;
  var pendingOrderList = <OrdersModel>[].obs;
  var deliveredOrderList = <OrdersModel>[].obs;
  var selectedOrder = Rxn<OrdersModel>();
  var cancelledOrderList = <OrdersModel>[].obs;
  RxBool isLoading = false.obs;
  RxBool isPendingLoading = false.obs;
  RxBool isDeliveredLoading = false.obs;
  RxBool isOrderLoading = false.obs;
  RxBool isCancelledLoading = false.obs;
  RxBool isCancelOrderLoading = false.obs;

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
      // Wrap reactive state updates in addPostFrameCallback
      WidgetsBinding.instance.addPostFrameCallback((_) {
        isDeliveredLoading(true);
      });

      List<OrdersModel> deliveredOrderItems =
          await OrderServices.getDeliveredOrder();

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (deliveredOrderItems.isNotEmpty) {
          deliveredOrderList.value = deliveredOrderItems;
        } else {
          deliveredOrderList.clear();
        }
      });
    } catch (e) {
      print(e);
    } finally {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        isDeliveredLoading(false);
      });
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

  Future<void> getCancelledOrders() async {
    try {
      // Wrap reactive state updates in addPostFrameCallback
      WidgetsBinding.instance.addPostFrameCallback((_) {
        isCancelledLoading(true);
      });

      List<OrdersModel> cancelledOrderItems =
          await OrderServices.getCancelledOrder();

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (cancelledOrderItems.isNotEmpty) {
          cancelledOrderList.value = cancelledOrderItems;
        } else {
          cancelledOrderList.clear();
        }
      });
    } catch (e) {
      print(e);
    } finally {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        isCancelledLoading(false);
      });
    }
  }

  Future<void> cancelOrder(String orderId, int productId) async {
    try {
      isCancelOrderLoading(true);

      String? errorMessage =
          await OrderServices.cancelOrder(orderId, productId);

      if (errorMessage == null) {
        showCustomSnackbar('Your Order has been Cancelled');
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (e) {
      showFailureSnackbar('Error', 'Failed To Cancel Ordere');
    } finally {
      isCancelOrderLoading(false);
    }
  }
}

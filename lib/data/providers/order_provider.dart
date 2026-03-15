import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/order.dart';
import '../services/order_service.dart';

final orderServiceProvider = Provider((ref) => OrderService());

final orderProvider = StateNotifierProvider<OrderNotifier, OrderState>((ref) {
  return OrderNotifier(ref.read(orderServiceProvider));
});

class OrderState {
  final List<Order> orders;
  final Order? selectedOrder;
  final bool isLoading;
  final String? error;

  OrderState({
    this.orders = const [],
    this.selectedOrder,
    this.isLoading = false,
    this.error,
  });

  OrderState copyWith({
    List<Order>? orders,
    Order? selectedOrder,
    bool? isLoading,
    String? error,
    bool clearSelectedOrder = false,
  }) {
    return OrderState(
      orders: orders ?? this.orders,
      selectedOrder: clearSelectedOrder ? null : (selectedOrder ?? this.selectedOrder),
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class OrderNotifier extends StateNotifier<OrderState> {
  final OrderService _orderService;

  OrderNotifier(this._orderService) : super(OrderState());

  Future<void> loadOrders() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final orders = await _orderService.getMyOrders();
      state = state.copyWith(orders: orders, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<void> loadOrderDetail(String orderId) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final order = await _orderService.getOrderDetail(orderId);
      state = state.copyWith(selectedOrder: order, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<bool> createOrder({
    required String shippingAddress,
    required String paymentMethod,
    required List<Map<String, dynamic>> orderItems,
    String? note,
    int? voucherId,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _orderService.createOrder(
        shippingAddress: shippingAddress,
        paymentMethod: paymentMethod,
        orderItems: orderItems,
        note: note,
        voucherId: voucherId,
      );
      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
      return false;
    }
  }

  Future<bool> cancelOrder(String orderId, {String? reason}) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _orderService.cancelOrder(orderId, reason: reason);
      await loadOrders();
      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
      return false;
    }
  }

  void clearSelectedOrder() {
    state = state.copyWith(clearSelectedOrder: true);
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

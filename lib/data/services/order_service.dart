import '../../core/constants/api_constants.dart';
import '../models/order.dart';
import 'api_client.dart';

class OrderService {
  final ApiClient _apiClient = ApiClient();

  Future<List<Order>> getMyOrders() async {
    final response = await _apiClient.get(ApiConstants.orders);
    
    final data = response.data;
    if (data is List) {
      return data.map((json) => Order.fromJson(json)).toList();
    } else if (data['data'] is List) {
      final List<dynamic> ordersJson = data['data'] ?? [];
      return ordersJson.map((json) => Order.fromJson(json)).toList();
    }
    return [];
  }

  Future<Order> getOrderDetail(String orderId) async {
    final response = await _apiClient.get('${ApiConstants.orders}/$orderId');
    
    final data = response.data;
    if (data is Map<String, dynamic>) {
      return Order.fromJson(data);
    }
    throw Exception('Không thể tải chi tiết đơn hàng');
  }

  Future<Order> createOrder({
    required String shippingAddress,
    required String paymentMethod,
    required List<Map<String, dynamic>> orderItems,
    String? note,
    int? voucherId,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.orders,
      data: {
        'shippingAddress': shippingAddress,
        'paymentMethod': paymentMethod,
        'orderItems': orderItems,
        'note': note,
        'voucherId': voucherId,
      },
    );
    
    final data = response.data;
    if (data is Map<String, dynamic>) {
      return Order.fromJson(data);
    } else if (data['data'] is Map<String, dynamic>) {
      return Order.fromJson(data['data']);
    }
    throw Exception('Không thể tạo đơn hàng');
  }

  Future<void> cancelOrder(String orderId, {String? reason}) async {
    final response = await _apiClient.put(
      '${ApiConstants.orders}/$orderId/cancel',
      data: reason,
    );
    
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Không thể hủy đơn hàng');
    }
  }

  Future<List<Order>> searchOrders({
    String? orderId,
    DateTime? from,
    DateTime? to,
    String? paymentStatus,
    String? tabStatus,
  }) async {
    final queryParams = <String, dynamic>{};
    
    if (orderId != null) queryParams['orderId'] = orderId;
    if (from != null) queryParams['from'] = from.toIso8601String();
    if (to != null) queryParams['to'] = to.toIso8601String();
    if (paymentStatus != null) queryParams['paymentStatus'] = paymentStatus;
    if (tabStatus != null) queryParams['tabStatus'] = tabStatus;

    final response = await _apiClient.get(
      '${ApiConstants.orders}/search',
      queryParameters: queryParams,
    );
    
    final data = response.data;
    if (data is List) {
      return data.map((json) => Order.fromJson(json)).toList();
    } else if (data['data'] is List) {
      final List<dynamic> ordersJson = data['data'] ?? [];
      return ordersJson.map((json) => Order.fromJson(json)).toList();
    }
    return [];
  }

  Future<bool> hasPurchased(String productId) async {
    final response = await _apiClient.get(
      '${ApiConstants.orders}/has-purchased',
      queryParameters: {'productId': productId},
    );
    
    final data = response.data;
    if (data is bool) return data;
    if (data['data'] != null) return data['data'] as bool;
    return false;
  }
}

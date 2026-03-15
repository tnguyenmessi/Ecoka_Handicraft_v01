import '../../core/utils/shared_prefs.dart';
import '../models/cart.dart';
import '../models/product.dart';

class CartService {
  // Thêm sản phẩm vào giỏ
  Future<void> addToCart(Product product, {int quantity = 1}) async {
    final cartItems = SharedPrefs.getCart();
    
    // Kiểm tra xem sản phẩm đã có trong giỏ chưa
    final existingIndex = cartItems.indexWhere(
      (item) => item['productId'] == product.productId,
    );

    if (existingIndex >= 0) {
      // Nếu đã có, tăng số lượng
      final currentQty = cartItems[existingIndex]['quantity'] as int;
      cartItems[existingIndex]['quantity'] = currentQty + quantity;
    } else {
      // Nếu chưa có, thêm mới
      cartItems.add({
        'productId': product.productId,
        'productName': product.productName,
        'price': product.finalPrice,
        'quantity': quantity,
        'image': product.fullMainImageUrl,
      });
    }

    await SharedPrefs.saveCart(cartItems);
  }

  // Lấy danh sách sản phẩm trong giỏ
  Cart getCart() {
    final cartItems = SharedPrefs.getCart();
    final items = cartItems.map((json) => CartItem.fromJson(json)).toList();
    return Cart(items: items);
  }

  // Cập nhật số lượng sản phẩm
  Future<void> updateQuantity(String productId, int quantity) async {
    if (quantity <= 0) {
      await removeFromCart(productId);
      return;
    }

    final cartItems = SharedPrefs.getCart();
    final index = cartItems.indexWhere((item) => item['productId'] == productId);
    
    if (index >= 0) {
      cartItems[index]['quantity'] = quantity;
      await SharedPrefs.saveCart(cartItems);
    }
  }

  // Xóa sản phẩm khỏi giỏ
  Future<void> removeFromCart(String productId) async {
    final cartItems = SharedPrefs.getCart();
    cartItems.removeWhere((item) => item['productId'] == productId);
    await SharedPrefs.saveCart(cartItems);
  }

  // Xóa toàn bộ giỏ hàng
  Future<void> clearCart() async {
    await SharedPrefs.clearCart();
  }

  // Lấy số lượng sản phẩm trong giỏ
  int getCartItemCount() {
    final cartItems = SharedPrefs.getCart();
    return cartItems.fold(0, (sum, item) => sum + (item['quantity'] as int));
  }

  // Kiểm tra giỏ hàng có sản phẩm không
  bool hasItems() {
    final cartItems = SharedPrefs.getCart();
    return cartItems.isNotEmpty;
  }

  // Lấy tổng tiền
  double getTotalAmount() {
    final cart = getCart();
    return cart.totalAmount;
  }

  // Lấy danh sách items cho đơn hàng
  List<Map<String, dynamic>> getOrderItems() {
    final cartItems = SharedPrefs.getCart();
    return cartItems.map((item) => {
      'productId': item['productId'],
      'productName': item['productName'],
      'price': item['price'],
      'quantity': item['quantity'],
    }).toList();
  }
}

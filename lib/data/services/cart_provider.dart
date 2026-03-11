import 'package:flutter/material.dart';
import '../models/cart.dart';
import '../models/product.dart';
import 'cart_service.dart';

class CartProvider extends ChangeNotifier {
  final CartService _cartService = CartService();
  
  Cart _cart = Cart(items: []);
  Cart get cart => _cart;
  
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  CartProvider() {
    loadCart();
  }

  void loadCart() {
    _cart = _cartService.getCart();
    notifyListeners();
  }

  Future<void> addToCart(Product product, {int quantity = 1}) async {
    _isLoading = true;
    notifyListeners();

    await _cartService.addToCart(product, quantity: quantity);
    loadCart();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateQuantity(String productId, int quantity) async {
    await _cartService.updateQuantity(productId, quantity);
    loadCart();
  }

  Future<void> removeFromCart(String productId) async {
    await _cartService.removeFromCart(productId);
    loadCart();
  }

  Future<void> clearCart() async {
    await _cartService.clearCart();
    loadCart();
  }

  int get itemCount => _cart.itemCount;
  double get totalAmount => _cart.totalAmount;
  bool get hasItems => _cart.isNotEmpty;
  bool get isEmpty => _cart.items.isEmpty;
  List<CartItem> get items => _cart.items;

  List<Map<String, dynamic>> getOrderItems() {
    return _cartService.getOrderItems();
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/cart.dart';
import '../models/product.dart';
import '../services/cart_service.dart';

final cartServiceProvider = Provider((ref) => CartService());

final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  return CartNotifier(ref.read(cartServiceProvider));
});

class CartState {
  final Cart cart;
  final bool isLoading;

  CartState({
    Cart? cart,
    this.isLoading = false,
  }) : cart = cart ?? Cart(items: []);

  CartState copyWith({
    Cart? cart,
    bool? isLoading,
  }) {
    return CartState(
      cart: cart ?? this.cart,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class CartNotifier extends StateNotifier<CartState> {
  final CartService _cartService;

  CartNotifier(this._cartService) : super(CartState()) {
    loadCart();
  }

  void loadCart() {
    final cart = _cartService.getCart();
    state = state.copyWith(cart: cart);
  }

  Future<void> addToCart(Product product, {int quantity = 1}) async {
    state = state.copyWith(isLoading: true);

    await _cartService.addToCart(product, quantity: quantity);
    loadCart();

    state = state.copyWith(isLoading: false);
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

  int get itemCount => state.cart.itemCount;
  double get totalAmount => state.cart.totalAmount;
  bool get hasItems => state.cart.isNotEmpty;
  bool get isEmpty => state.cart.items.isEmpty;
  List<CartItem> get items => state.cart.items;

  List<Map<String, dynamic>> getOrderItems() {
    return _cartService.getOrderItems();
  }
}

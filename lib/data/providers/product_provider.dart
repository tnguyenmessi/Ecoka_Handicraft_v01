import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';
import '../services/product_service.dart';

final productServiceProvider = Provider((ref) => ProductService());

final productProvider = StateNotifierProvider<ProductNotifier, ProductState>((ref) {
  return ProductNotifier(ref.read(productServiceProvider));
});

class ProductState {
  final List<Product> products;
  final List<Category> categories;
  final Product? selectedProduct;
  final bool isLoading;
  final String? error;

  ProductState({
    this.products = const [],
    this.categories = const [],
    this.selectedProduct,
    this.isLoading = false,
    this.error,
  });

  ProductState copyWith({
    List<Product>? products,
    List<Category>? categories,
    Product? selectedProduct,
    bool? isLoading,
    String? error,
    bool clearSelectedProduct = false,
  }) {
    return ProductState(
      products: products ?? this.products,
      categories: categories ?? this.categories,
      selectedProduct: clearSelectedProduct ? null : (selectedProduct ?? this.selectedProduct),
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class ProductNotifier extends StateNotifier<ProductState> {
  final ProductService _productService;

  ProductNotifier(this._productService) : super(ProductState());

  Future<void> loadProducts() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final products = await _productService.getAllProducts();
      state = state.copyWith(products: products, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<void> loadCategories() async {
    try {
      final categories = await _productService.getAllCategories();
      state = state.copyWith(categories: categories);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> loadProductsByCategory(int categoryId) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final products = await _productService.getProductsByCategory(categoryId);
      state = state.copyWith(products: products, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<void> searchProducts(String keyword) async {
    if (keyword.isEmpty) {
      await loadProducts();
      return;
    }

    state = state.copyWith(isLoading: true, error: null);

    try {
      final products = await _productService.searchProducts(keyword);
      state = state.copyWith(products: products, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<void> loadProductDetail(String productId) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final product = await _productService.getProductDetail(productId);
      state = state.copyWith(selectedProduct: product, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  void clearSelectedProduct() {
    state = state.copyWith(clearSelectedProduct: true);
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

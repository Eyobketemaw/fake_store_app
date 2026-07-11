import 'package:flutter/material.dart';

class CartItem {
  final dynamic product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  double get totalPrice {
    return _items.fold(0, (total, item) {
      double price = double.tryParse(item.product['product_price']?.toString() ?? '0') ?? 0;
      return total + price * item.quantity;
    });
  }

  void addToCart(dynamic product) {
    // Check if already in cart
    final existingIndex = _items.indexWhere((item) => item.product['asin'] == product['asin']);

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void removeFromCart(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}

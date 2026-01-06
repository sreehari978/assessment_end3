import 'package:flutter/material.dart';
import 'package:module3_end/product/product.dart';
class CartItem {
  final Product product;
  int quantity;
  CartItem({required this.product, this.quantity = 1});
}
class CartProvider with ChangeNotifier {
  final Map<int, CartItem> _items = {};
  List<CartItem> get items => _items.values.toList();
  int get itemCount => _items.length;
  double get totalCartValue {
    double total = 0.0;
    _items.forEach((key, item) {
      total += item.product.price * item.quantity;
    });
    return total;
  }
  void addItem(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity++;
    } else {
      _items.putIfAbsent(
        product.id,
        () => CartItem(product: product),
      );
    }
    notifyListeners();
  }
  void removeItem(int productId) {
    _items.remove(productId);
    notifyListeners();
  }
 void incrementQuantity(int productId) {
    if (_items.containsKey(productId)) {
      _items[productId]!.quantity++;
      notifyListeners();
    }
  }
  void decrementQuantity(int productId) {
    if (_items.containsKey(productId) && _items[productId]!.quantity > 1) {
      _items[productId]!.quantity--;
      notifyListeners();
    } else if (_items.containsKey(productId) && _items[productId]!.quantity == 1) {
      removeItem(productId);
    }
  }
}
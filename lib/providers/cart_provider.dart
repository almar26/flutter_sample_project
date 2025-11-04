import 'package:flutter/material.dart';

import '../models/product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => _items;

  void addToCart(Product product) {
    // _items[product.id] = product;
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity++;
    } else {
      _items[product.id] = CartItem(product: product);
    }
    notifyListeners();
  }

  void remoFromCart(String id) {
    _items.remove(id);
    notifyListeners();
  }

  void incrementQuantity(String id) {
    if (_items.containsKey(id)) {
      _items[id]!.quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(String id) {
    if (_items.containsKey(id)) {
      if (_items[id]!.quantity > 1) {
        _items[id]!.quantity--;
      } else {
        _items.remove(id);
      }
      notifyListeners();
    }
  }

  double get totalPrice {
    double total = 0;
    _items.forEach((key, cartItem) {
      total += cartItem.product.price * cartItem.quantity;
    });
    return total;
    // return _items.values.fold(0, (sum, item) => sum + item.price);
  }

  int get count {
    int total = 0;
    _items.forEach((key, item) => total += item.quantity);
    return total;
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  // int get count => _items.length;
}

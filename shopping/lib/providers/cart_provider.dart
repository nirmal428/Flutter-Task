
import 'package:flutter/material.dart';
import '../models/cart_item_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItemModel> _items = [
    CartItemModel(
      id: '1',
      name: 'Wireless Headphones',
      imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30b?w=400',
      price: 1499,
      quantity: 1,
    ),
    CartItemModel(
      id: '2',
      name: 'Smart Watch',
      imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400',
      price: 2499,
      quantity: 2,
    ),
    CartItemModel(
      id: '3',
      name: 'Running Shoes',
      imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400',
      price: 1999,
      quantity: 1,
    ),
  ];

  List<CartItemModel> get items => _items;

  int get totalItems {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  double get subtotal {
    return _items.fold(
      0,
      (sum, item) => sum + (item.price * item.quantity),
    );
  }

  double get discount {
    return subtotal * 0.10;
  }

  double get deliveryCharges {
    return _items.isEmpty || subtotal >= 3000 ? 0 : 50;
  }

  double get totalAmount {
    return subtotal - discount + deliveryCharges;
  }

  void increaseQuantity(String id) {
    final index = _items.indexWhere((item) => item.id == id);

    if (index != -1) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  void decreaseQuantity(String id) {
    final index = _items.indexWhere((item) => item.id == id);

    if (index != -1 && _items[index].quantity > 1) {
      _items[index].quantity--;
      notifyListeners();
    }
  }

  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}

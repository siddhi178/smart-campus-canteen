// ignore: unused_import
import 'package:flutter/material.dart';

// Global Cart Manager
class CartManager {
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  // Cart items list
  final List<Map<String, dynamic>> _cartItems = [];

  // Get all cart items
  List<Map<String, dynamic>> get cartItems => _cartItems;

  // Add item to cart
  void addItem(String name, String desc, String price, String imagePath) {
    // Check if item already exists in cart
    int existingIndex = _cartItems.indexWhere((item) => item['name'] == name);

    if (existingIndex != -1) {
      // Item exists, increase quantity
      _cartItems[existingIndex]['quantity']++;
    } else {
      // New item, add to cart
      _cartItems.add({
        'name': name,
        'desc': desc,
        'price': int.parse(price.replaceAll('₹', '')),
        'imagePath': imagePath,
        'quantity': 1,
      });
    }
  }

  // Remove item from cart
  void removeItem(int index) {
    if (index >= 0 && index < _cartItems.length) {
      _cartItems.removeAt(index);
    }
  }

  // Update quantity
  void updateQuantity(int index, int quantity) {
    if (index >= 0 && index < _cartItems.length) {
      _cartItems[index]['quantity'] = quantity;
    }
  }

  // Get total items count
  int get itemCount => _cartItems.length;

  // Get total price
  int get totalPrice {
    int total = 0;
    for (var item in _cartItems) {
      total += (item['price'] as int) * (item['quantity'] as int);
    }
    return total;
  }

  // Clear cart
  void clearCart() {
    _cartItems.clear();
  }
}

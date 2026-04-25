import 'package:flutter/material.dart';

class CartModel extends ChangeNotifier {
  final List _shopItems = [
    [
      "Broccoli",
      "4.00",
      "lib/product_images/broccoli_ic.png",
      Colors.green
    ],
    [
      "Banana",
      "2.50",
      "lib/product_images/banana_ic.png",
      Colors.yellow
    ],
    [
      "Watermelon",
      "12.80",
      "lib/product_images/watermelon_ic.png",
      Colors.red
    ],
    [
      "Milk",
      "1.00",
      "lib/product_images/milk_ic.png",
      Colors.blue
    ],
  ];

  List _cartItems = [];

  get shopItems => _shopItems;
  get cartItems => _cartItems;

  void addItemToCart(int index) {
    _cartItems.add(_shopItems[index]);
    notifyListeners();
  }

  void removeItemFromCart(int index) {
    _cartItems.removeAt(index);
    notifyListeners();
  }

  String calculateTotal() {
    double totalPrice = 0;
    for (int i = 0; i < _cartItems.length; i++) {
      totalPrice += double.parse(_cartItems[i][1]);
    }
    return totalPrice.toStringAsFixed(2);
  }
}
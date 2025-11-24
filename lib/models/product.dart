import 'package:flutter/material.dart';

class Product {
  final String id;
  final String categoryId;
  final String name;
  final int price;
  final IconData icon;

  const Product({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.price,
    required this.icon,
  });

  // Optional: helper to show price formatted
  String get priceRp => 'Rp ${price.toString()}';
}

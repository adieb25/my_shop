import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/product.dart';

const categories = [
  Category(id: 'c1', name: 'Makanan', icon: Icons.fastfood),
  Category(id: 'c2', name: 'Minuman', icon: Icons.local_drink),
  Category(id: 'c3', name: 'Elektronik', icon: Icons.devices),
];

const products = [
  Product(id: 'p1', categoryId: 'c1', name: 'Nasi Goreng', price: 20000, icon: Icons.ramen_dining),
  Product(id: 'p2', categoryId: 'c1', name: 'Sate', price: 25000, icon: Icons.set_meal),
  Product(id: 'p3', categoryId: 'c2', name: 'Teh Manis', price: 8000, icon: Icons.emoji_food_beverage),
  Product(id: 'p4', categoryId: 'c2', name: 'Jus Jeruk', price: 12000, icon: Icons.local_cafe),
  Product(id: 'p5', categoryId: 'c3', name: 'Headphone', price: 150000, icon: Icons.headphones),
  Product(id: 'p6', categoryId: 'c3', name: 'Powerbank', price: 90000, icon: Icons.battery_charging_full),
];

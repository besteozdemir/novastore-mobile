import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product.dart';

Future<List<Product>> loadProducts() async {
  final source = await rootBundle.loadString('assets/data/products.json');
  final entries = jsonDecode(source) as List<dynamic>;
  return [
    for (final entry in entries)
      Product.fromJson(entry as Map<String, dynamic>),
  ];
}

List<Product> filterProducts(
  Iterable<Product> products, {
  required String query,
  String? category,
}) {
  final search = _searchKey(query.trim());
  return products.where((product) {
    return (category == null || product.category == category) &&
        (_searchKey(product.name).contains(search) ||
            _searchKey(product.category).contains(search));
  }).toList();
}

// Fold Turkish letters so both "tişört" and keyboard input like "tisort" match.
String _searchKey(String value) => value
    .toLowerCase()
    .replaceAll('\u0307', '')
    .replaceAll('ı', 'i')
    .replaceAll('ç', 'c')
    .replaceAll('ğ', 'g')
    .replaceAll('ö', 'o')
    .replaceAll('ş', 's')
    .replaceAll('ü', 'u');

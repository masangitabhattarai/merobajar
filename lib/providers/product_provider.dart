import 'package:flutter/material.dart';
import '../data/api/product_service.dart';
import '../data/models/product.dart';

class ProductProvider with ChangeNotifier {
  List<Product> products = [];
  bool isLoading = false;

  Future<void> loadProducts() async {
    isLoading = true;
    notifyListeners();

    products = await ProductService.fetchProducts();

    isLoading = false;
    notifyListeners();
  }
}

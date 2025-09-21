import 'package:e_commerce_and_admin_app/models/viewed_product_model.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class ViewedProductProvider with ChangeNotifier {
  final Map<String, ViewedProductModel> _viewedProductItems = {};
  Map<String, ViewedProductModel> get getWishListItems {
    return _viewedProductItems;
  }

  // bool isProductInViewedProduct({required String productId}) {
  //   return _viewedProductItems.containsKey(productId);
  // }

  void addProductToHistory({required String productId}) {
    _viewedProductItems.putIfAbsent(
      productId,
      () => ViewedProductModel(id: Uuid().v4(), productId: productId),
    );

    notifyListeners();
  }

  // void clearLocalWishList() {
  //   _viewedProductItems.clear();
  //   notifyListeners();
  // }
}

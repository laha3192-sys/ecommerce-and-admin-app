import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_and_admin_app/constants/constants.dart';
import 'package:flutter/material.dart';

class ProductModel with ChangeNotifier {
  final String productId,
      productTitle,
      productPrice,
      productCategory,
      productDescreption,
      productImage,
      productQuantity;
  Timestamp? createdAt;

  ProductModel({
    required this.productId,
    required this.productTitle,
    required this.productPrice,
    required this.productCategory,
    required this.productDescreption,
    required this.productImage,
    required this.productQuantity,
    this.createdAt,
  });

  factory ProductModel.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return ProductModel(
      productId: data[kProductId],
      productTitle: data[kProductTitle],
      productPrice: data[kProductPrice],
      productCategory: data[kProductCategory],
      productDescreption: data[kProductDescription],
      productImage: data[kProductImage],
      productQuantity: data[kProductQuantity],
      createdAt: data[kCreatedAt],
    );
  }
}

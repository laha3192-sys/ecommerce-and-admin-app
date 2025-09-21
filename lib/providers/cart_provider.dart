import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_and_admin_app/constants/constants.dart';
import 'package:e_commerce_and_admin_app/models/cart_model.dart';
import 'package:e_commerce_and_admin_app/models/product_model.dart';
import 'package:e_commerce_and_admin_app/providers/product_provider.dart';
import 'package:e_commerce_and_admin_app/services/my_app_method.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:uuid/uuid.dart';

class CartProvider with ChangeNotifier {
  final Map<String, CartModel> _cartItems = {};
  Map<String, CartModel> get getCartItems {
    return _cartItems;
  }

  //firebase

  final usersDB = FirebaseFirestore.instance.collection(kUsers);
  final _auth = FirebaseAuth.instance;
  Future<void> addToCartToFirebase({
    required String productId,
    required int qty,
    required BuildContext context,
  }) async {
    final User? user = _auth.currentUser;
    if (user == null) {
      MyAppMethod.showErrorOrWarningDialog(
        context: context,
        title: "No user found",
        function: () {},
      );
      return;
    }
    final uid = user.uid;
    final cartId = Uuid().v4();
    try {
      usersDB.doc(uid).update({
        kUserCart: FieldValue.arrayUnion([
          {kCartId: cartId, kProductId: productId, kQuantity: qty},
        ]),
      });
      await fetchCart();
      Fluttertoast.showToast(msg: "Item has been added to cart");
    } catch (e) {
      rethrow;
    }
  }

  Future<void> fetchCart() async {
    User? user = _auth.currentUser;
    if (user == null) {
      _cartItems.clear();
      return;
    }
    try {
      final userDoc = await usersDB.doc(user.uid).get();
      final data = userDoc.data();
      // containsKey بشوف حقل usercart موجود ولا لا
      if (data == null || !data.containsKey(kUserCart)) {
        return;
      }
      final leng = userDoc.get(kUserCart).length;
      for (var index = 0; index < leng; index++) {
        _cartItems.putIfAbsent(
          userDoc.get(kUserCart)[index][kProductId],
          () => CartModel(
            cartId: userDoc.get(kUserCart)[index][kCartId],
            productId: userDoc.get(kUserCart)[index][kProductId],
            quantity: userDoc.get(kUserCart)[index][kQuantity],
          ),
        );
      }
    } catch (e) {
      rethrow;
    }
    notifyListeners();
  }

  Future<void> removeItemCartFromFirebase({
    required String cartId,
    required String productId,
    required int qty,
  }) async {
    User? user = _auth.currentUser;
    try {
      await usersDB.doc(user!.uid).update({
        kUserCart: FieldValue.arrayRemove(([
          {kCartId: cartId, kProductId: productId, kQuantity: qty},
        ])),
      });
      _cartItems.remove(productId);
      await fetchCart();
    } catch (e) {
      rethrow;
    }
    notifyListeners();
  }

  Future<void> clearCartFromFirebase() async {
    User? user = _auth.currentUser;
    try {
      await usersDB.doc(user!.uid).update({kUserCart: []});
      _cartItems.clear();
    } catch (e) {
      rethrow;
    }
    notifyListeners();
  }

  //local
  bool isProductInCart({required String productId}) {
    return _cartItems.containsKey(productId);
  }

  void addProductToCart({required String productId}) {
    _cartItems.putIfAbsent(
      productId,
      () => CartModel(cartId: Uuid().v4(), productId: productId, quantity: 1),
    );
    notifyListeners();
  }

  void updateQuanrity({required String productId, required int quantity}) {
    _cartItems.update(
      productId,
      (item) => CartModel(
        cartId: item.cartId,
        productId: productId,
        quantity: quantity,
      ),
    );
    notifyListeners();
  }

  double getTotal({required ProductProvider productProvider}) {
    double total = 0;
    _cartItems.forEach((key, value) {
      final ProductModel? getcurrentProduct = productProvider.findByProductId(
        value.productId,
      );
      if (getcurrentProduct == null) {
        total += 0.0;
      } else {
        final price = double.tryParse(getcurrentProduct.productPrice);
        if (price != null) {
          total += price * value.quantity;
        } else {
          debugPrint(
            "⚠️ Invalid product price: ${getcurrentProduct.productPrice}",
          );
        }
      }
    });
    return total;
  }

  int getQty() {
    int total = 0;
    _cartItems.forEach((key, value) {
      total += value.quantity;
    });
    return total;
  }

  void removeOneItem({required String productId}) {
    _cartItems.remove(productId);
    notifyListeners();
  }

  void clearLocalCart() {
    _cartItems.clear();
    notifyListeners();
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_and_admin_app/constants/constants.dart';
import 'package:e_commerce_and_admin_app/models/wishlist_model.dart';
import 'package:e_commerce_and_admin_app/services/my_app_method.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:uuid/uuid.dart';

class WishlistProvider with ChangeNotifier {
  final Map<String, WishlistModel> _wishListItems = {};
  Map<String, WishlistModel> get getWishListItems {
    return _wishListItems;
  }

  bool isProductInWishList({required String productId}) {
    return _wishListItems.containsKey(productId);
  }

  //firebase

  final usersDB = FirebaseFirestore.instance.collection(kUsers);
  final _auth = FirebaseAuth.instance;
  Future<void> addToWishListToFirebase({
    required String productId,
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
    final wishListId = Uuid().v4();
    try {
      usersDB.doc(uid).update({
        kUserWish: FieldValue.arrayUnion([
          {kWishListIdtId: wishListId, kProductId: productId},
        ]),
      });
      // await fetchWishList();
      Fluttertoast.showToast(msg: "Item has been added to Wishlist");
    } catch (e) {
      rethrow;
    }
  }

  Future<void> fetchWishList() async {
    User? user = _auth.currentUser;
    if (user == null) {
      _wishListItems.clear();
      return;
    }
    try {
      final userDoc = await usersDB.doc(user.uid).get();
      final data = userDoc.data();
      // containsKey بشوف حقل userwish موجود ولا لا
      if (data == null || !data.containsKey(kUserWish)) {
        return;
      }
      final leng = userDoc.get(kUserWish).length;
      for (var index = 0; index < leng; index++) {
        _wishListItems.putIfAbsent(
          userDoc.get(kUserWish)[index][kProductId],
          () => WishlistModel(
            id: userDoc.get(kUserWish)[index][kWishListIdtId],
            productId: userDoc.get(kUserWish)[index][kProductId],
          ),
        );
      }
    } catch (e) {
      rethrow;
    }
    notifyListeners();
  }

  Future<void> removeItemWishListFromFirebase({
    required String wishlistId,
    required String productId,
  }) async {
    User? user = _auth.currentUser;
    try {
      await usersDB.doc(user!.uid).update({
        kUserWish: FieldValue.arrayRemove(([
          {kWishListIdtId: wishlistId, kProductId: productId},
        ])),
      });
      _wishListItems.remove(productId);
      // await fetchWishList();
    } catch (e) {
      rethrow;
    }
    notifyListeners();
  }

  Future<void> clearWishListFromFirebase() async {
    User? user = _auth.currentUser;
    try {
      await usersDB.doc(user!.uid).update({kUserWish: []});
      _wishListItems.clear();
    } catch (e) {
      rethrow;
    }
    notifyListeners();
  }

  //local

  void addOrRemoveFromWishList({required String productId}) {
    if (_wishListItems.containsKey(productId)) {
      _wishListItems.remove(productId);
    } else {
      _wishListItems.putIfAbsent(
        productId,
        () => WishlistModel(id: Uuid().v4(), productId: productId),
      );
    }
    notifyListeners();
  }

  void clearLocalWishList() {
    _wishListItems.clear();
    notifyListeners();
  }
}

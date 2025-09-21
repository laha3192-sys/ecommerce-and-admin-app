import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_and_admin_app/constants/constants.dart';
import 'package:e_commerce_and_admin_app/models/order_model.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class OrdersProvider with ChangeNotifier {
  final List<OrderModel> orders = [];
  List<OrderModel> get getOrders => orders;

  Future<List<OrderModel>> fetchOrders() async {
    // final auth = FirebaseAuth.instance;
    // User? user = auth.currentUser;
    // final uid = user!.uid;
    try {
      await FirebaseFirestore.instance.collection(kOrdersAdvanced).get().then((
        orderSnapshot,
      ) {
        orders.clear();
        for (var element in orderSnapshot.docs) {
          orders.insert(
            0,
            OrderModel(
              orderId: element.get(kOrderId),
              userId: element.get(kUserId),
              productId: element.get(kProductId),
              productTitle: element.get(kProductTitle).toString(),
              username: element.get(kUserId),
              price: element.get(kProductPrice).toString(),
              imageUrl: element.get(kProductImage),
              quantity: element.get(kQuantity).toString(),
              orderDate: element.get(kOrderDate),
            ),
          );
        }
      });
      return orders;
    } catch (e) {
      rethrow;
    }
  }

  //firebase

  Future<void> deleteOrder({required String orderId}) async {
    try {
      await FirebaseFirestore.instance
          .collection(kOrdersAdvanced)
          .doc(orderId)
          .delete();

      // شيل الأوردر من الليست
      orders.removeWhere((order) => order.orderId == orderId);
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }
}

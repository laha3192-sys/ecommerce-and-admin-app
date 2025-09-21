import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_and_admin_app/constants/constants.dart';
import 'package:e_commerce_and_admin_app/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserProvider with ChangeNotifier {
  UserModel? userModel;
  UserModel? get getUserModel {
    return userModel;
  }

  Future<UserModel?> fetchUserInfo() async {
    final FirebaseAuth auth = FirebaseAuth.instance;
    User? user = auth.currentUser;

    if (user == null) return null;

    var uid = user.uid;

    try {
      final userDocRef = FirebaseFirestore.instance.collection(kUsers).doc(uid);
      final userDoc = await userDocRef.get();

      if (!userDoc.exists) {
        return null; // المستخدم جديد ولسه البيانات متسجلتش
      }

      final userData = userDoc.data()!;

      userModel = UserModel(
        userId: userData[kUserId],
        userName: userData[kUserName],
        userImage: userData[kUserImage],
        userEmail: userData[kUserEmail],
        createdAt: userData[kCreatedAt],

        // بشوف اسم user cart موجود ولا لا in firestore
        userCart: userData.containsKey(kUserCart) ? userData[kUserCart] : [],

        // بشوف اسم user wish موجود ولا لا in firestore
        userWish: userData.containsKey(kUserWish) ? userData[kUserWish] : [],
      );

      return userModel;
    } on FirebaseException catch (e) {
      throw e.message.toString();
    } catch (e) {
      throw e.toString();
    }
  }
}

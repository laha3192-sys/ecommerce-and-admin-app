import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_and_admin_app/constants/constants.dart';
import 'package:e_commerce_and_admin_app/screens/root_screen.dart';
import 'package:e_commerce_and_admin_app/services/my_app_method.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:ionicons/ionicons.dart';

class SignInWithGoogleButton extends StatelessWidget {
  const SignInWithGoogleButton({super.key});

  Future<void> _googleSignIn({required BuildContext context}) async {
    final googleSignIn = GoogleSignIn(); // ← أنشئ كائن جديد

    final googleAccount = await googleSignIn.signIn();

    if (googleAccount != null) {
      final googleAuth = await googleAccount.authentication;
      if (googleAuth.accessToken != null && googleAuth.idToken != null) {
        try {
          final authResults = await FirebaseAuth.instance.signInWithCredential(
            GoogleAuthProvider.credential(
              accessToken: googleAuth.accessToken,
              idToken: googleAuth.idToken,
            ),
          );
          //بتاكد هو مستخدم جديد ولا لا لو سجلنا قبل كدا مش هيبعت بيانات المستخدم علي firestore لانه متسجل قبل كدا
          if (authResults.additionalUserInfo!.isNewUser) {
            await FirebaseFirestore.instance
                .collection(kUsers)
                .doc(authResults.user!.uid)
                .set({
                  kUserId: authResults.user!.uid,
                  kUserName: authResults.user!.displayName,
                  kUserImage: authResults.user!.photoURL,
                  kUserEmail: authResults.user!.email,
                  kCreatedAt: Timestamp.now(),
                  kUserWish: [],
                  kUserCart: [],
                });
          }

          WidgetsBinding.instance.addPostFrameCallback((_) async {
            Navigator.pushNamed(context, RootScreen.routName);
          });
        } on FirebaseException catch (e) {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            await MyAppMethod.showErrorOrWarningDialog(
              context: context,
              title: "An error has been occured ${e.message}",
              function: () {},
            );
          });
        } catch (e) {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            await MyAppMethod.showErrorOrWarningDialog(
              context: context,
              title: "An error has been occured $e",
              function: () {},
            );
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.all(12),
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: () async {
        await _googleSignIn(context: context); // ← اربط الزر بالدالة
      },
      icon: const Icon(Ionicons.logo_google, color: Colors.red),
      label: const Text(
        'Sign in with Google',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }
}

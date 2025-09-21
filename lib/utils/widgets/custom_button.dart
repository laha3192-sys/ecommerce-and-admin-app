import 'package:e_commerce_and_admin_app/screens/auth/login_screen.dart';
import 'package:e_commerce_and_admin_app/services/my_app_method.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.red,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
      ),
      icon: Icon(Icons.login),
      onPressed: () async {
        await Navigator.pushNamed(context, LoginScreen.routName);
        await MyAppMethod.showErrorOrWarningDialog(
          context: context,
          title: 'Are you sure?',
          function: () {},
          isError: false,
        );
      },
      label: Text('Login'),
    );
  }
}

import 'package:e_commerce_and_admin_app/providers/theme_provider.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/profile_screen_body.dart';
import 'package:e_commerce_and_admin_app/services/assets_manager.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/animated_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  User? user = FirebaseAuth.instance.currentUser;
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(AssetsManager.shoppingCart),
        ),
        title: AnimatedText(
          appBarText: 'Shop Smart',
          baseColor: Colors.purple,
          highlightColor: Colors.red,
        ),
      ),
      body: ProfileScreenBody(themeProvider: themeProvider),
    );
  }
}

import 'package:e_commerce_and_admin_app/providers/orders_provider.dart';
import 'package:e_commerce_and_admin_app/providers/user_provider.dart';
import 'package:e_commerce_and_admin_app/screens/landing_screen.dart';
import 'package:e_commerce_and_admin_app/screens/root_screen.dart';
import 'package:e_commerce_and_admin_app/constants/theme_data.dart';
import 'package:e_commerce_and_admin_app/firebase_options.dart';
import 'package:e_commerce_and_admin_app/providers/cart_provider.dart';
import 'package:e_commerce_and_admin_app/providers/product_provider.dart';
import 'package:e_commerce_and_admin_app/providers/theme_provider.dart';
import 'package:e_commerce_and_admin_app/providers/viewed_product_provider.dart';
import 'package:e_commerce_and_admin_app/providers/wishlist_provider.dart';
import 'package:e_commerce_and_admin_app/screens/auth/forgot_password_screen.dart';
import 'package:e_commerce_and_admin_app/screens/auth/login_screen.dart';
import 'package:e_commerce_and_admin_app/screens/auth/register_screen.dart';
import 'package:e_commerce_and_admin_app/screens/inner_screens/orders/orders_screen.dart';
import 'package:e_commerce_and_admin_app/screens/inner_screens/product_details.dart';
import 'package:e_commerce_and_admin_app/screens/inner_screens/viewed_recently_screen.dart';
import 'package:e_commerce_and_admin_app/screens/inner_screens/wishlist_screen.dart';
import 'package:e_commerce_and_admin_app/screens/search_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const EcommerceAndAdminApp());
}

class EcommerceAndAdminApp extends StatelessWidget {
  const EcommerceAndAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => ProductProvider()),

        ChangeNotifierProvider(create: (context) => CartProvider()),
        ChangeNotifierProvider(create: (context) => WishlistProvider()),
        ChangeNotifierProvider(create: (context) => ViewedProductProvider()),
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider(create: (context) => OrdersProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Ecommerce and Admin App',
            theme: Styles.themeData(
              isDarkTheme: themeProvider.getIsDarkTheme,
              context: context,
            ),
            // home: LoginScreen(),
            home: LandingScreen(),
            routes: {
              ProductDetails.routName: (context) => const ProductDetails(),
              WishlistScreen.routName: (context) => const WishlistScreen(),
              ViewedRecentlyScreen.routName: (context) =>
                  const ViewedRecentlyScreen(),
              RegisterScreen.routName: (context) => const RegisterScreen(),
              LoginScreen.routName: (context) => const LoginScreen(),
              SearchScreen.routName: (context) => const SearchScreen(),
              OrdersScreen.routName: (context) => const OrdersScreen(),
              ForgotPasswordScreen.routName: (context) =>
                  const ForgotPasswordScreen(),
              RootScreen.routName: (context) => const RootScreen(),
            },
          );
        },
      ),
    );
  }
}

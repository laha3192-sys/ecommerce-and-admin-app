import 'package:e_commerce_and_admin_app/providers/theme_provider.dart';
import 'package:e_commerce_and_admin_app/screens/inner_screens/orders/orders_screen.dart';
import 'package:e_commerce_and_admin_app/screens/inner_screens/viewed_recently_screen.dart';
import 'package:e_commerce_and_admin_app/screens/inner_screens/wishlist_screen.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/custom_general_list_tile.dart';
import 'package:e_commerce_and_admin_app/services/assets_manager.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ProfileGeneralBody extends StatelessWidget {
  const ProfileGeneralBody({super.key, required this.themeProvider, this.user});
  final User? user;

  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: 'General',
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
          SizedBox(height: 10),
          user == null
              ? SizedBox.shrink()
              : CustomGeneralListTile(
                  imagePath: AssetsManager.ordersIcon,
                  text: 'All Orders',
                  function: () async {
                    await Navigator.pushNamed(context, OrdersScreen.routName);
                  },
                ),
          user == null
              ? SizedBox.shrink()
              : CustomGeneralListTile(
                  imagePath: AssetsManager.wishListIcon,
                  text: 'Wishlist',
                  function: () async {
                    await Navigator.pushNamed(context, WishlistScreen.routName);
                  },
                ),
          CustomGeneralListTile(
            imagePath: AssetsManager.viewRecently,
            text: 'Viewed Recently',
            function: () async {
              await Navigator.pushNamed(context, ViewedRecentlyScreen.routName);
            },
          ),
          CustomGeneralListTile(
            imagePath: AssetsManager.addressIcon,
            text: 'Address',
            function: () {},
          ),
          SizedBox(height: 15, child: Divider()),
          SizedBox(height: 8),
          CustomText(
            text: 'Settings',
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(height: 10),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: Image.asset(AssetsManager.themeIcon, height: 25),
            title: Text(
              themeProvider.getIsDarkTheme ? 'dark mode' : 'light mode',
            ),
            value: themeProvider.getIsDarkTheme,
            onChanged: (value) {
              themeProvider.setDarkTheme(themeValue: value);
            },
          ),
          SizedBox(height: 15, child: Divider()),
        ],
      ),
    );
  }
}

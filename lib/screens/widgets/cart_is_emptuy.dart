import 'package:e_commerce_and_admin_app/screens/widgets/empty_page.dart';
import 'package:e_commerce_and_admin_app/services/assets_manager.dart';
import 'package:flutter/material.dart';

class CartIsEmpty extends StatelessWidget {
  const CartIsEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: EmptyPage(
        imagePath: AssetsManager.shoopingBasket,
        title: 'Your cart is empty ',
        subTitle:
            'Looks like you didn\'t add anything yet to your cart\ngo ahead and start shopping now ',
        buttonText: 'Shop now',
      ),
    );
  }
}

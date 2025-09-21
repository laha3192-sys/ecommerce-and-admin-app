import 'package:e_commerce_and_admin_app/providers/cart_provider.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/cart_details.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/cart_is_emptuy.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  final bool isEmpty = false;
  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return cartProvider.getCartItems.isEmpty ? CartIsEmpty() : CartDetails();
  }
}

import 'package:e_commerce_and_admin_app/models/cart_model.dart';
import 'package:e_commerce_and_admin_app/providers/cart_provider.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartQuantityBottomSheet extends StatelessWidget {
  const CartQuantityBottomSheet({super.key, required this.cartModel});
  final CartModel cartModel;
  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          SizedBox(height: 20),
          Container(
            height: 6,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: 30,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    cartProvider.updateQuanrity(
                      productId: cartModel.productId,
                      quantity: index + 1,
                    );
                    Navigator.pop(context);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: Center(child: CustomText(text: '${index + 1}')),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

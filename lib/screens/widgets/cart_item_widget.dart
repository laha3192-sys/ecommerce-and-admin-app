import 'package:e_commerce_and_admin_app/models/cart_model.dart';
import 'package:e_commerce_and_admin_app/providers/cart_provider.dart';
import 'package:e_commerce_and_admin_app/providers/product_provider.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/cart_quantity_bottom_sheet.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/heart_botton.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:provider/provider.dart';

class CartItemWidget extends StatelessWidget {
  const CartItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cartModelProvider = Provider.of<CartModel>(context);
    final productProvider = Provider.of<ProductProvider>(context);
    final getCurrentProduct = productProvider.findByProductId(
      cartModelProvider.productId,
    );
    final cartProvider = Provider.of<CartProvider>(context);

    Size size = MediaQuery.of(context).size;
    return getCurrentProduct == null
        ? SizedBox.shrink()
        : FittedBox(
            child: IntrinsicWidth(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(12),
                      child: FancyShimmerImage(
                        imageUrl: getCurrentProduct.productImage,
                        height: size.height * .2,
                        width: size.height * .2,
                      ),
                    ),
                    SizedBox(width: 10),
                    IntrinsicWidth(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                width: size.width * .6,
                                child: CustomText(
                                  text: getCurrentProduct.productTitle,
                                  fontWeight: FontWeight.bold,
                                  maxLines: 2,
                                ),
                              ),
                              Column(
                                children: [
                                  IconButton(
                                    onPressed: () async {
                                      await cartProvider
                                          .removeItemCartFromFirebase(
                                            cartId: cartModelProvider.cartId,
                                            productId:
                                                getCurrentProduct.productId,
                                            qty: cartModelProvider.quantity,
                                          );
                                      // cartProvider.removeOneItem(
                                      //   productId: getCurrentProduct.productId,
                                      // );
                                    },
                                    icon: Icon(Icons.clear, color: Colors.red),
                                  ),
                                  HeartBottoun(
                                    productId: getCurrentProduct.productId,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomText(
                                text: "${getCurrentProduct.productPrice}\$",
                                fontSize: 20,
                                color: Colors.blue,
                              ),
                              OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      30,
                                    ),
                                  ),
                                  side: BorderSide(
                                    width: 2,
                                    color: Colors.blue,
                                  ),
                                ),
                                icon: Icon(IconlyLight.arrowDown2),
                                onPressed: () async {
                                  await showModalBottomSheet(
                                    backgroundColor: Theme.of(
                                      context,
                                    ).scaffoldBackgroundColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadiusGeometry.only(
                                        topLeft: Radius.circular(16),
                                        topRight: Radius.circular(16),
                                      ),
                                    ),
                                    context: context,
                                    builder: (context) {
                                      return CartQuantityBottomSheet(
                                        cartModel: cartModelProvider,
                                      );
                                    },
                                  );
                                },
                                label: Text(
                                  'Qty: ${cartModelProvider.quantity}',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
  }
}

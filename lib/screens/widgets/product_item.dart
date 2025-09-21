import 'package:cached_network_image/cached_network_image.dart'; // أضف الاستيراد
import 'package:e_commerce_and_admin_app/providers/cart_provider.dart';
import 'package:e_commerce_and_admin_app/providers/product_provider.dart';
import 'package:e_commerce_and_admin_app/providers/viewed_product_provider.dart';
import 'package:e_commerce_and_admin_app/screens/inner_screens/product_details.dart';
import 'package:e_commerce_and_admin_app/services/my_app_method.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/heart_botton.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductItem extends StatefulWidget {
  const ProductItem({super.key, required this.productId});
  final String productId;

  @override
  State<ProductItem> createState() => _ProductItemState();
}

class _ProductItemState extends State<ProductItem> {
  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final getCurrentProduct = productProvider.findByProductId(widget.productId);
    final cartProvider = Provider.of<CartProvider>(context);
    final viewedProvider = Provider.of<ViewedProductProvider>(context);

    Size size = MediaQuery.of(context).size;
    if (getCurrentProduct == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.all(3),
      child: GestureDetector(
        onTap: () async {
          viewedProvider.addProductToHistory(
            productId: getCurrentProduct.productId,
          );
          await Navigator.pushNamed(
            context,
            ProductDetails.routName,
            arguments: getCurrentProduct.productId,
          );
        },
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CachedNetworkImage(
                imageUrl: getCurrentProduct.productImage,
                width: double.infinity,
                height: size.height * .22,
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    const Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) => Container(
                  width: double.infinity,
                  height: size.height * .22,
                  color: Colors.grey.shade300,
                  child: Icon(
                    Icons.image_not_supported,
                    size: 50,
                    color: Colors.grey.shade700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Flexible(
                  flex: 5,
                  child: CustomText(
                    text: getCurrentProduct.productTitle,
                    fontWeight: FontWeight.bold,
                    textOverflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ),
                Flexible(
                  flex: 2,
                  child: HeartBottoun(productId: getCurrentProduct.productId),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    flex: 3,
                    child: CustomText(
                      text: '${getCurrentProduct.productPrice}\$',
                      fontSize: 16,
                    ),
                  ),
                  Flexible(
                    child: Material(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.lightBlue,
                      child: InkWell(
                        splashColor: Colors.red,
                        borderRadius: BorderRadius.circular(16),
                        onTap: () async {
                          if (cartProvider.isProductInCart(
                            productId: getCurrentProduct.productId,
                          )) {
                            return;
                          }
                          // cartProvider.addProductToCart(
                          //   productId: getCurrentProduct.productId,
                          // );
                          try {
                            await cartProvider.addToCartToFirebase(
                              productId: getCurrentProduct.productId,
                              qty: 1,
                              context: context,
                            );
                          } catch (e) {
                            MyAppMethod.showErrorOrWarningDialog(
                              context: context,
                              title: e.toString(),
                              function: () {},
                            );
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(
                            cartProvider.isProductInCart(
                                  productId: getCurrentProduct.productId,
                                )
                                ? Icons.check
                                : Icons.add_shopping_cart_rounded,
                            size: 20,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}

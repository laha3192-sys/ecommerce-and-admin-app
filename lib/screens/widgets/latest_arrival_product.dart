import 'package:cached_network_image/cached_network_image.dart'; // أضف الاستيراد
import 'package:e_commerce_and_admin_app/models/product_model.dart';
import 'package:e_commerce_and_admin_app/providers/cart_provider.dart';
import 'package:e_commerce_and_admin_app/providers/viewed_product_provider.dart';
import 'package:e_commerce_and_admin_app/screens/inner_screens/product_details.dart';
import 'package:e_commerce_and_admin_app/services/my_app_method.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/heart_botton.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LatestArrivalProduct extends StatelessWidget {
  const LatestArrivalProduct({super.key});

  @override
  Widget build(BuildContext context) {
    final productModel = Provider.of<ProductModel>(context);
    final viewedProvider = Provider.of<ViewedProductProvider>(context);
    final cartProvider = Provider.of<CartProvider>(context);

    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () async {
          viewedProvider.addProductToHistory(productId: productModel.productId);
          await Navigator.pushNamed(
            context,
            ProductDetails.routName,
            arguments: productModel.productId,
          );
        },
        child: SizedBox(
          width: size.width * .45,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    imageUrl: productModel.productImage,
                    width: size.width * .28,
                    height: size.width * .28,
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        const Center(child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) => Container(
                      width: size.width * .28,
                      height: size.width * .28,
                      color: Colors.grey.shade300,
                      child: Icon(
                        Icons.image_not_supported,
                        size: 50,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 7),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: productModel.productTitle,
                      fontSize: 16,
                      maxLines: 2,
                      textOverflow: TextOverflow.ellipsis,
                    ),
                    FittedBox(
                      child: Row(
                        children: [
                          HeartBottoun(productId: productModel.productId),
                          IconButton(
                            onPressed: () async {
                              if (cartProvider.isProductInCart(
                                productId: productModel.productId,
                              )) {
                                return;
                              }
                              // cartProvider.addProductToCart(
                              //   productId: getCurrentProduct.productId,
                              // );
                              try {
                                await cartProvider.addToCartToFirebase(
                                  productId: productModel.productId,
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
                            icon: const Icon(
                              Icons.add_shopping_cart_rounded,
                              size: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                    FittedBox(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: CustomText(
                          text: '${productModel.productPrice}\$',
                          color: Colors.blue,
                          fontSize: 14,
                        ),
                      ),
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

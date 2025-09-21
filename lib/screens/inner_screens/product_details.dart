import 'package:e_commerce_and_admin_app/providers/cart_provider.dart';
import 'package:e_commerce_and_admin_app/providers/product_provider.dart';
import 'package:e_commerce_and_admin_app/services/my_app_method.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/animated_text.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/heart_botton.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductDetails extends StatelessWidget {
  static const routName = '/ProductDetails';
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final productProvider = Provider.of<ProductProvider>(
      context,
      listen: false,
    );
    final productId = ModalRoute.of(context)!.settings.arguments as String;
    final getCurrentProduct = productProvider.findByProductId(productId);
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.canPop(context) ? Navigator.pop(context) : null;
          },
          icon: Icon(Icons.arrow_back_ios, size: 18),
        ),
        centerTitle: true,
        title: AnimatedText(
          appBarText: 'Shop Smart',
          baseColor: Colors.purple,
          highlightColor: Colors.red,
        ),
      ),
      body: getCurrentProduct == null
          ? SizedBox.shrink()
          : SingleChildScrollView(
              child: Column(
                children: [
                  FancyShimmerImage(
                    imageUrl: getCurrentProduct.productImage,
                    height: size.height * .35,
                    width: double.infinity,
                    boxFit: BoxFit.contain,
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Flexible(
                              child: Text(
                                getCurrentProduct.productTitle,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            SizedBox(width: 16),
                            CustomText(
                              text: '${getCurrentProduct.productPrice}\$',
                              fontSize: 20,
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              HeartBottoun(
                                productId: getCurrentProduct.productId,
                                materialColor: Colors.blue.shade300,
                              ),

                              SizedBox(width: 10),
                              Expanded(
                                child: SizedBox(
                                  height: kBottomNavigationBarHeight - 10,
                                  child: ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      foregroundColor: Colors.white,
                                      backgroundColor: Colors.lightBlue,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(16),
                                      ),
                                    ),
                                    icon: Icon(
                                      cartProvider.isProductInCart(
                                            productId:
                                                getCurrentProduct.productId,
                                          )
                                          ? Icons.check
                                          : Icons.add_shopping_cart_rounded,
                                    ),
                                    onPressed: () async {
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
                                          productId:
                                              getCurrentProduct.productId,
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
                                      // if (cartProvider.isProductInCart(
                                      //   productId: getCurrentProduct.productId,
                                      // )) {
                                      //   return;
                                      // }
                                      // cartProvider.addProductToCart(
                                      //   productId: getCurrentProduct.productId,
                                      // );
                                    },
                                    label: Text(
                                      cartProvider.isProductInCart(
                                            productId:
                                                getCurrentProduct.productId,
                                          )
                                          ? 'In Cart'
                                          : 'Add to cart',
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                              text: 'About this item',
                              fontWeight: FontWeight.bold,
                              maxLines: 2,
                            ),
                            CustomText(
                              text: 'In ${getCurrentProduct.productCategory}',
                              fontSize: 16,
                            ),
                          ],
                        ),
                        SizedBox(height: 25),
                        CustomText(
                          text: getCurrentProduct.productDescreption,
                          fontSize: 16,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

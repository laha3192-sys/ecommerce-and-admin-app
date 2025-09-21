import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_and_admin_app/constants/constants.dart';
import 'package:e_commerce_and_admin_app/providers/cart_provider.dart';
import 'package:e_commerce_and_admin_app/providers/product_provider.dart';
import 'package:e_commerce_and_admin_app/providers/user_provider.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/cart_bottom_check_out.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/cart_item_widget.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/loading_manager.dart';
import 'package:e_commerce_and_admin_app/services/assets_manager.dart';
import 'package:e_commerce_and_admin_app/services/my_app_method.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

class CartDetails extends StatefulWidget {
  const CartDetails({super.key});

  @override
  State<CartDetails> createState() => _CartDetailsState();
}

class _CartDetailsState extends State<CartDetails> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final productProvider = Provider.of<ProductProvider>(
      context,
      listen: false,
    );
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    return Scaffold(
      bottomSheet: CartBottomCheckOut(
        function: () async {
          await placeOrder(
            cartProvider: cartProvider,
            productProvider: productProvider,
            userProvider: userProvider,
          );
        },
      ),
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(AssetsManager.shoppingCart),
        ),
        title: CustomText(
          text: 'Cart(${cartProvider.getCartItems.length})',
          fontWeight: FontWeight.bold,
        ),
        actions: [
          IconButton(
            onPressed: () {
              MyAppMethod.showErrorOrWarningDialog(
                isError: false,
                context: context,
                title: "Remove items",
                function: () async {
                  // cartProvider.clearLocalCart();
                  await cartProvider.clearCartFromFirebase();
                },
              );
            },
            icon: Icon(Icons.delete_forever_rounded),
          ),
        ],
      ),
      body: LoadingManager(
        isLoading: isLoading,
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.only(top: 10),
                itemCount: cartProvider.getCartItems.length,
                itemBuilder: (context, index) {
                  return ChangeNotifierProvider.value(
                    value: cartProvider.getCartItems.values
                        .toList()
                        .reversed
                        .toList()[index],
                    child: CartItemWidget(),
                  );
                },
              ),
            ),
            SizedBox(height: kBottomNavigationBarHeight + 10),
          ],
        ),
      ),
    );
  }

  Future<void> placeOrder({
    required CartProvider cartProvider,
    required ProductProvider productProvider,
    required UserProvider userProvider,
  }) async {
    final auth = FirebaseAuth.instance;
    User? user = auth.currentUser;
    if (user == null) {
      return;
    }
    final uid = user.uid;
    try {
      setState(() {
        isLoading = true;
      });
      cartProvider.getCartItems.forEach((key, value) async {
        final getCurrentProduct = productProvider.findByProductId(
          value.productId,
        );
        final orderId = const Uuid().v4();
        await FirebaseFirestore.instance
            .collection(kOrdersAdvanced)
            .doc(orderId)
            .set({
              kOrderId: orderId,
              kUserId: uid,
              kProductId: value.productId,
              kProductTitle: getCurrentProduct!.productTitle,
              kProductPrice:
                  double.parse(getCurrentProduct.productPrice) * value.quantity,
              kTotalPrice: cartProvider.getTotal(
                productProvider: productProvider,
              ),
              kQuantity: value.quantity,
              kProductImage: getCurrentProduct.productImage,
              kUserName: userProvider.getUserModel!.userName,
              kOrderDate: Timestamp.now(),
            });
      });
      await cartProvider.clearCartFromFirebase();
      cartProvider.clearLocalCart();
    } catch (e) {
      MyAppMethod.showErrorOrWarningDialog(
        context: context,
        title: e.toString(),
        function: () {},
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }
}

import 'package:dynamic_height_grid_view/dynamic_height_grid_view.dart';
import 'package:e_commerce_and_admin_app/providers/wishlist_provider.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/empty_page.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/product_item.dart';
import 'package:e_commerce_and_admin_app/services/assets_manager.dart';
import 'package:e_commerce_and_admin_app/services/my_app_method.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});
  static const routName = '/WishlistScreen';
  @override
  Widget build(BuildContext context) {
    final wishListProvider = Provider.of<WishlistProvider>(context);

    return wishListProvider.getWishListItems.isEmpty
        ? Scaffold(
            body: EmptyPage(
              imagePath: AssetsManager.wishlistImage,
              title: 'Your wishlist is empty ',
              subTitle:
                  'Looks like you didn\'t add anything yet to your cart\ngo ahead and start shopping now ',
              buttonText: 'Shop now',
            ),
          )
        : Scaffold(
            appBar: AppBar(
              leading: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(AssetsManager.wishlistImage),
              ),
              title: CustomText(
                text: 'wishlist (${wishListProvider.getWishListItems.length})',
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
                        wishListProvider.clearWishListFromFirebase();
                        wishListProvider.clearLocalWishList();
                      },
                    );
                  },
                  icon: Icon(Icons.delete_forever_rounded),
                ),
              ],
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Expanded(
                    child: DynamicHeightGridView(
                      itemCount: wishListProvider.getWishListItems.length,
                      builder: (context, index) {
                        return ProductItem(
                          productId: wishListProvider.getWishListItems.values
                              .toList()[index]
                              .productId,
                        );
                      },
                      crossAxisCount: 2,
                    ),
                  ),
                ],
              ),
            ),
          );
  }
}

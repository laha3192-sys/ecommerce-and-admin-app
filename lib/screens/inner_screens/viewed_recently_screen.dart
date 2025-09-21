import 'package:dynamic_height_grid_view/dynamic_height_grid_view.dart';
import 'package:e_commerce_and_admin_app/providers/viewed_product_provider.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/empty_page.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/product_item.dart';
import 'package:e_commerce_and_admin_app/services/assets_manager.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ViewedRecentlyScreen extends StatelessWidget {
  const ViewedRecentlyScreen({super.key});
  static const routName = '/ViewedRecentlyScreen';
  @override
  Widget build(BuildContext context) {
    final viewedProvider = Provider.of<ViewedProductProvider>(context);
    return viewedProvider.getWishListItems.isEmpty
        ? Scaffold(
            body: EmptyPage(
              imagePath: AssetsManager.shoopingBasket,
              title: 'Your Viewed Recently is empty ',
              subTitle:
                  'Looks like you didn\'t add anything yet to your cart\ngo ahead and start shopping now ',
              buttonText: 'Shop now',
            ),
          )
        : Scaffold(
            appBar: AppBar(
              leading: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(AssetsManager.shoppingCart),
              ),
              title: CustomText(
                text:
                    'Viewed Recently (${viewedProvider.getWishListItems.length})',
                fontWeight: FontWeight.bold,
              ),
              actions: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.delete_forever_rounded),
                ),
              ],
            ),
            body: DynamicHeightGridView(
              itemCount: viewedProvider.getWishListItems.length,
              builder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ProductItem(
                    productId: viewedProvider.getWishListItems.values
                        .toList()[index]
                        .productId,
                  ),
                );
              },
              crossAxisCount: 2,
            ),
          );
  }
}

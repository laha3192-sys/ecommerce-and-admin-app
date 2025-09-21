import 'package:e_commerce_and_admin_app/providers/wishlist_provider.dart';
import 'package:e_commerce_and_admin_app/services/my_app_method.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:provider/provider.dart';

class HeartBottoun extends StatefulWidget {
  const HeartBottoun({
    super.key,
    this.size = 22,
    this.materialColor = Colors.transparent,
    required this.productId,
  });
  final double size;
  final Color? materialColor;
  final String productId;
  @override
  State<HeartBottoun> createState() => _HeartBottounState();
}

class _HeartBottounState extends State<HeartBottoun> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    final wishListProvider = Provider.of<WishlistProvider>(context);
    return Container(
      decoration: BoxDecoration(
        color: widget.materialColor,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        style: IconButton.styleFrom(shape: CircleBorder()),
        onPressed: () async {
          // wishListProvider.addOrRemoveFromWishList(productId: widget.productId);
          setState(() {
            isLoading = true;
          });
          try {
            if (wishListProvider.getWishListItems.containsKey(
              widget.productId,
            )) {
              wishListProvider.removeItemWishListFromFirebase(
                wishlistId:
                    wishListProvider.getWishListItems[widget.productId]!.id,
                productId: widget.productId,
              );
            } else {
              wishListProvider.addToWishListToFirebase(
                productId: widget.productId,
                context: context,
              );
            }
            await wishListProvider.fetchWishList();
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
        },
        icon: isLoading
            ? CircularProgressIndicator(color: Colors.blue)
            : Icon(
                wishListProvider.isProductInWishList(
                      productId: widget.productId,
                    )
                    ? IconlyBold.heart
                    : IconlyLight.heart,
                size: widget.size,
                color:
                    wishListProvider.isProductInWishList(
                      productId: widget.productId,
                    )
                    ? Colors.red
                    : Colors.grey,
              ),
      ),
    );
  }
}

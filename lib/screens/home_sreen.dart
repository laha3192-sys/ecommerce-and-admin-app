import 'package:card_swiper/card_swiper.dart';
import 'package:e_commerce_and_admin_app/constants/app_constants.dart';
import 'package:e_commerce_and_admin_app/providers/product_provider.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/category_rounded_widget.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/latest_arrival_product.dart';
import 'package:e_commerce_and_admin_app/services/assets_manager.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/animated_text.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeSreen extends StatelessWidget {
  const HomeSreen({super.key});
  // static const routName = '/HomeSreen';
  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);

    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(AssetsManager.shoppingCart),
        ),
        title: AnimatedText(
          appBarText: 'Shop Smart',
          baseColor: Colors.purple,
          highlightColor: Colors.red,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8),
              SizedBox(
                height: size.height * .24,
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(16),
                  child: Swiper(
                    itemCount: AppConstants.bannersImages.length,
                    itemBuilder: (context, index) {
                      return Image.asset(
                        AppConstants.bannersImages[index],
                        fit: BoxFit.fill,
                      );
                    },
                    autoplay: true,
                    pagination: SwiperPagination(
                      alignment: Alignment.bottomCenter,
                      builder: DotSwiperPaginationBuilder(
                        color: Colors.white,
                        activeColor: Colors.red,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              Visibility(
                visible: productProvider.getProducts.isNotEmpty,
                child: CustomText(
                  text: 'Latest arrival',
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
              SizedBox(height: 15),
              Visibility(
                visible: productProvider.getProducts.isNotEmpty,
                child: SizedBox(
                  height: size.height * .2,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: productProvider.getProducts.length < 10
                        ? productProvider.getProducts.length
                        : 10,
                    itemBuilder: (context, index) {
                      return ChangeNotifierProvider.value(
                        value: productProvider.getProducts[index],
                        child: LatestArrivalProduct(),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: 15),
              CustomText(
                text: 'Categories',
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
              SizedBox(height: 15),
              GridView.count(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 4,
                children: List.generate(AppConstants.categoriesList.length, (
                  index,
                ) {
                  return CategoryRoundedWidget(
                    image: AppConstants.categoriesList[index].image,
                    name: AppConstants.categoriesList[index].name,
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:dynamic_height_grid_view/dynamic_height_grid_view.dart';
import 'package:e_commerce_and_admin_app/models/product_model.dart';
import 'package:e_commerce_and_admin_app/providers/product_provider.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/product_item.dart';
import 'package:e_commerce_and_admin_app/services/assets_manager.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  static const routName = '/SearchScreen';
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController searchController;
  @override
  void initState() {
    searchController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<ProductModel> productListSearch = [];

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    String? passedCategory =
        ModalRoute.of(context)!.settings.arguments as String?;
    final List<ProductModel> productList = passedCategory == null
        ? productProvider.getProducts
        : productProvider.findByCategory(categoryName: passedCategory);

    return GestureDetector(
      onTap: () {
        // لما بضغط بره الحقل بيلغي تحديدها (TEXT FIELD)
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(AssetsManager.shoppingCart),
          ),
          title: CustomText(
            text: passedCategory ?? 'Search',
            fontWeight: FontWeight.bold,
          ),
        ),
        body: productList.isEmpty
            ? Center(
                child: CustomText(
                  text: 'No Product Found',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              )
            : StreamBuilder<List<ProductModel>>(
                stream: productProvider.fetchProductsStream(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(color: Colors.blue),
                    );
                  } else if (snapshot.hasError) {
                    return Center(
                      child: CustomText(
                        text: snapshot.error.toString(),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  } else if (snapshot.data == null) {
                    return Center(
                      child: CustomText(
                        text: "No product has been added",
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  }
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        SizedBox(height: 15),
                        TextField(
                          onChanged: (value) {
                            // setState(() {
                            //   productListSearch = productProvider.searchQuery(
                            //     searchText: searchController.text,
                            //   );
                            // });
                          },
                          onSubmitted: (value) {
                            setState(() {
                              productListSearch = productProvider.searchQuery(
                                searchText: searchController.text,
                                passedList: productList,
                              );
                            });
                          },
                          controller: searchController,
                          decoration: InputDecoration(
                            hintText: 'Search',
                            filled: true,
                            prefixIcon: Icon(Icons.search),
                            suffixIcon: GestureDetector(
                              onTap: () {
                                searchController.clear();
                                // لما بضغط بره الحقل بيلغي تحديدها (TEXT FIELD)
                                FocusScope.of(context).unfocus();
                              },
                              child: Icon(Icons.clear, color: Colors.red),
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        if (searchController.text.isNotEmpty &&
                            productListSearch.isEmpty) ...[
                          Center(
                            child: CustomText(
                              text: "No Result Found",
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                        Expanded(
                          child: DynamicHeightGridView(
                            itemCount: searchController.text.isNotEmpty
                                ? productListSearch.length
                                : productList.length,
                            builder: (context, index) {
                              return ProductItem(
                                productId: searchController.text.isNotEmpty
                                    ? productListSearch[index].productId
                                    : productList[index].productId,
                              );
                            },
                            crossAxisCount: 2,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}

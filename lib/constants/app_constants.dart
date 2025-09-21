import 'package:e_commerce_and_admin_app/models/category_model.dart';
import 'package:e_commerce_and_admin_app/services/assets_manager.dart';

class AppConstants {
  static const String productImageUrl =
      'https://png.pngitem.com/pimgs/s/165-1651935_nike-air-max-sneakers-nike-air-force-1.png';

  static List<String> bannersImages = [
    AssetsManager.banner1,
    AssetsManager.banner2,
  ];

  static List<CategoryModel> categoriesList = [
    CategoryModel(
      id: AssetsManager.phonesCategory,
      image: AssetsManager.phonesCategory,
      name: 'Phones',
    ),
    CategoryModel(
      id: AssetsManager.laptopCategory,
      image: AssetsManager.laptopCategory,
      name: 'Laptops',
    ),
    CategoryModel(
      id: AssetsManager.electronicsCategory,
      image: AssetsManager.electronicsCategory,
      name: 'Electronics',
    ),
    CategoryModel(
      id: AssetsManager.watchesCategory,
      image: AssetsManager.watchesCategory,
      name: 'Watches',
    ),
    CategoryModel(
      id: AssetsManager.clothesCategory,
      image: AssetsManager.clothesCategory,
      name: 'Clothes',
    ),
    CategoryModel(
      id: AssetsManager.shoesCategory,
      image: AssetsManager.shoesCategory,
      name: 'Shoes',
    ),
    CategoryModel(
      id: AssetsManager.booksCategory,
      image: AssetsManager.booksCategory,
      name: 'Books',
    ),
    CategoryModel(
      id: AssetsManager.cosmeticsCategory,
      image: AssetsManager.cosmeticsCategory,
      name: 'Cosmetics',
    ),
  ];
}

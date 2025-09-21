import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_and_admin_app/constants/constants.dart';
import 'package:e_commerce_and_admin_app/models/product_model.dart';
import 'package:flutter/material.dart';

class ProductProvider with ChangeNotifier {
  final List<ProductModel> _products = [];
  List<ProductModel> get getProducts {
    return _products;
  }

  ProductModel? findByProductId(String productId) {
    if (_products.where((element) => element.productId == productId).isEmpty) {
      return null;
    }
    return _products.firstWhere((element) => element.productId == productId);
  }

  List<ProductModel> findByCategory({required String categoryName}) {
    List<ProductModel> categoryList = _products
        .where(
          (element) => element.productCategory.toLowerCase().contains(
            categoryName.toLowerCase(),
          ),
        )
        .toList();
    return categoryList;
  }

  List<ProductModel> searchQuery({
    required String searchText,
    required List<ProductModel> passedList,
  }) {
    List<ProductModel> searchList = passedList
        .where(
          (element) => element.productTitle.toLowerCase().contains(
            searchText.toLowerCase(),
          ),
        )
        .toList();
    return searchList;
  }

  final ProductDB = FirebaseFirestore.instance.collection(kProducts);
  Future<List<ProductModel>> fetchProducts() async {
    try {
      await ProductDB.orderBy(kCreatedAt, descending: false).get().then((
        productsSnapshot,
      ) {
        _products.clear();
        for (var element in productsSnapshot.docs) {
          _products.insert(0, ProductModel.fromFirestore(element));
        }
      });
      notifyListeners();
      return _products;
    } catch (e) {
      rethrow;
    }
  }

  Stream<List<ProductModel>> fetchProductsStream() {
    try {
      return ProductDB.snapshots().map((snapshot) {
        _products.clear();
        for (var element in snapshot.docs) {
          _products.insert(0, ProductModel.fromFirestore(element));
        }
        return _products;
      });
    } catch (e) {
      rethrow;
    }
  }

  // final List<ProductModel> _products = [
  //   // ===== Phones =====
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'iPhone 14 Pro',
  //     productPrice: '999',
  //     productCategory: 'Phones',
  //     productDescreption: 'Apple smartphone with A16 chip and triple camera.',
  //     productImage:
  //         'https://im.bestcheck.de/img/1000000/1062000/1062259_64cba38922ec8e9dc6de8a108a137032ea7c88e9580e08fda088601261fe041d.png?im=BackgroundColor%2Ccolor%3Dffffff&hash=81bf7dcb6914642ecf495fdb13eca60ebef565349185030cd7954829821ad372',
  //     productQuantity: '15',
  //   ),
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Samsung Galaxy \nS23 Ultra',
  //     productPrice: '1199',
  //     productCategory: 'Phones',
  //     productDescreption: 'Flagship Android phone with 200MP camera.',
  //     productImage:
  //         'https://tse1.mm.bing.net/th/id/OIP.spv1L-wMzAX0ftr5lOUO4QHaEm?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3',
  //     productQuantity: '20',
  //   ),
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Google Pixel 7',
  //     productPrice: '599',
  //     productCategory: 'Phones',
  //     productDescreption: 'Clean Android experience with powerful camera.',
  //     productImage:
  //         'https://tse2.mm.bing.net/th/id/OIP.PtPzOZYICyCBNoXzo7BkUAHaEK?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3',
  //     productQuantity: '18',
  //   ),

  //   // ===== Laptops =====
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'MacBook Pro 16',
  //     productPrice: '2499',
  //     productCategory: 'Laptops',
  //     productDescreption: 'Apple laptop with M2 Max chip.',
  //     productImage:
  //         'https://magarticles.magzter.com/articles/5272/392732/5e32814832100/Macbook-Pro-16-Inch-Late-2019.jpg',
  //     productQuantity: '8',
  //   ),
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Dell XPS 13',
  //     productPrice: '1099',
  //     productCategory: 'Laptops',
  //     productDescreption: 'Sleek ultrabook with Intel Core i7.',
  //     productImage:
  //         'https://cdn.mos.cms.futurecdn.net/yokW5Xumus6zyB3aKDssS3-1200-80.jpg',
  //     productQuantity: '12',
  //   ),
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'HP Spectre x360',
  //     productPrice: '1299',
  //     productCategory: 'Laptops',
  //     productDescreption: '2-in-1 premium convertible laptop.',
  //     productImage:
  //         'https://tse3.mm.bing.net/th/id/OIP.p7i_DnK7tqXL08DO0cRomgHaFj?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3',
  //     productQuantity: '10',
  //   ),

  //   // ===== Electronics =====
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Sony WH-1000XM5',
  //     productPrice: '399',
  //     productCategory: 'Electronics',
  //     productDescreption: 'Noise-cancelling wireless headphones.',
  //     productImage:
  //         'https://www.soundphilereview.com/wp-content/uploads/2022/11/Sony-WH1000XM5-review.jpg',
  //     productQuantity: '25',
  //   ),
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Apple AirPods Pro 2',
  //     productPrice: '249',
  //     productCategory: 'Electronics',
  //     productDescreption: 'Wireless earbuds with active noise cancellation.',
  //     productImage:
  //         'https://tse2.mm.bing.net/th/id/OIP._Q12ZS1RNKP61wbsw-hckAHaEK?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3',
  //     productQuantity: '40',
  //   ),
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Samsung 4K Smart TV',
  //     productPrice: '799',
  //     productCategory: 'Electronics',
  //     productDescreption: '55-inch Ultra HD LED Smart TV.',
  //     productImage:
  //         'https://tse2.mm.bing.net/th/id/OIP.VcWMNduACg3SQG1u_oc8qgHaGk?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3',
  //     productQuantity: '5',
  //   ),

  //   // ===== Watches =====
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Rolex Submariner',
  //     productPrice: '8500',
  //     productCategory: 'Watches',
  //     productDescreption: 'Luxury diving watch made of stainless steel.',
  //     productImage:
  //         'https://img.chrono24.com/images/uhren/28820792-b8z8bkj47cbt713azlqqz42e-ExtraLarge.jpg',
  //     productQuantity: '3',
  //   ),
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Apple Watch Series 8',
  //     productPrice: '499',
  //     productCategory: 'Watches',
  //     productDescreption: 'Smartwatch with health tracking and GPS.',
  //     productImage:
  //         'https://www.insidehook.com/wp-content/uploads/2022/10/Apple-Watch-Series-8-GPS-Celluar-41mm.jpg',
  //     productQuantity: '22',
  //   ),

  //   // ===== Clothes =====
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Men\'s Leather Jacket',
  //     productPrice: '199',
  //     productCategory: 'Clothes',
  //     productDescreption: 'Genuine leather jacket, warm and stylish.',
  //     productImage:
  //         'https://ae01.alicdn.com/kf/HTB1Ojy3gKuSBuNjSsziq6zq8pXa4/Formal-Real-Sheepskin-Leather-100-Natural-Leather-Jacket-Genuine-Sheepskin-Clothing-4xl-New-Spring-Men-Outwear.jpg',
  //     productQuantity: '20',
  //   ),
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Women\'s Summer Dress',
  //     productPrice: '49',
  //     productCategory: 'Clothes',
  //     productDescreption: 'Lightweight floral dress for summer.',
  //     productImage:
  //         'https://i.pinimg.com/originals/ed/04/25/ed04253f644525fbfcef3065c4d246d5.jpg',
  //     productQuantity: '35',
  //   ),

  //   // ===== Shoes =====
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Nike Air Max 270',
  //     productPrice: '150',
  //     productCategory: 'Shoes',
  //     productDescreption: 'Popular running shoes with air cushion.',
  //     productImage:
  //         'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/01d2c672-228b-4ea3-a2c9-ffdfbd9fa387/air-max-270-mens-shoes-KkLcGR.png',
  //     productQuantity: '30',
  //   ),
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Adidas Ultraboost',
  //     productPrice: '180',
  //     productCategory: 'Shoes',
  //     productDescreption: 'Responsive running shoes with boost midsole.',
  //     productImage:
  //         'https://cdn.mos.cms.futurecdn.net/e7kYrxvd4hdZqvU4Saet5D.jpg',
  //     productQuantity: '25',
  //   ),

  //   // ===== Books =====
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Atomic Habits',
  //     productPrice: '18',
  //     productCategory: 'Books',
  //     productDescreption: 'Build good habits, break bad ones.',
  //     productImage:
  //         'https://images-na.ssl-images-amazon.com/images/I/91bYsX41DVL.jpg',
  //     productQuantity: '50',
  //   ),
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'The 7 Habits of Highly Effective People',
  //     productPrice: '20',
  //     productCategory: 'Books',
  //     productDescreption: 'A self-help book by Stephen R. Covey.',
  //     productImage: 'https://m.media-amazon.com/images/I/81ueWQNjsML.jpg',
  //     productQuantity: '30',
  //   ),

  //   // ===== Cosmetics =====
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Maybelline Fit Me Foundation',
  //     productPrice: '12',
  //     productCategory: 'Cosmetics',
  //     productDescreption: 'Foundation for normal to oily skin.',
  //     productImage:
  //         'https://th.bing.com/th/id/R.d33f339ba6198ac0a3856a1ad2b49032?rik=xpYExIl9RvtkCg&riu=http%3a%2f%2fwww.behindthescenesmakeup.com%2fwp-content%2fuploads%2f2016%2f02%2fIMG_0362.jpg&ehk=m1Iw7Nj%2fMkrUU3WQeAo24%2b4UbibhxTpIYi%2b%2b8GL8A8k%3d&risl=&pid=ImgRaw&r=0',
  //     productQuantity: '100',
  //   ),
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'L\'Oréal Paris Lipstick',
  //     productPrice: '10',
  //     productCategory: 'Cosmetics',
  //     productDescreption: 'Matte long-lasting lipstick.',
  //     productImage:
  //         'https://tse3.mm.bing.net/th/id/OIP.30B88ofCt8VYmZmsQ6BF2AHaJ4?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3',
  //     productQuantity: '150',
  //   ),
  //   // ===== Accessories =====
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Ray-Ban Sunglasses',
  //     productPrice: '129',
  //     productCategory: 'Accessories',
  //     productDescreption: 'Classic aviator sunglasses with UV protection.',
  //     productImage:
  //         'https://solsticesunglasses.com/cdn/shop/files/8056597965507_angle_2c6dbd67-82b4-482c-b9f9-e023f2ef6e82_1800x1800.jpg?v=1700238058',
  //     productQuantity: '45',
  //   ),
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Leather Wallet',
  //     productPrice: '39',
  //     productCategory: 'Accessories',
  //     productDescreption:
  //         'Genuine leather men’s wallet with multiple compartments.',
  //     productImage:
  //         'https://tse3.mm.bing.net/th/id/OIP.UajiEm6VOm2QL-I2daoVuwHaHa?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3',
  //     productQuantity: '60',
  //   ),
  //   ProductModel(
  //     productId: Uuid().v4(),
  //     productTitle: 'Women\'s Handbag',
  //     productPrice: '79',
  //     productCategory: 'Accessories',
  //     productDescreption: 'Stylish and spacious handbag for women.',
  //     productImage:
  //         'https://ae01.alicdn.com/kf/HTB1LGXkMXXXXXcTXFXXq6xXFXXX0/Handbags-2016-new-European-and-American-OL-women-bag-fashion-Office-Ladies-handbags-Shoulder-Messenger-Handbag.jpg',
  //     productQuantity: '35',
  //   ),
  // ];
}

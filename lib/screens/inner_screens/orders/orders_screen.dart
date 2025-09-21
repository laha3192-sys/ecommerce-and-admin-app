import 'package:e_commerce_and_admin_app/providers/orders_provider.dart';
import 'package:e_commerce_and_admin_app/screens/inner_screens/orders/orders_widget_free.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/empty_page.dart';
import 'package:e_commerce_and_admin_app/services/assets_manager.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});
  static const routName = '/OrdersScreen';

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  bool isEmptyOrders = false;
  bool isLoading = true;
  bool isInit = true;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (isInit) {
      Provider.of<OrdersProvider>(context, listen: false).fetchOrders().then((
        _,
      ) {
        setState(() {
          isLoading = false;
        });
      });
      isInit = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final ordersProvider = Provider.of<OrdersProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          text: "placed orders",
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator(color: Colors.blue))
          : ordersProvider.getOrders.isEmpty
          ? EmptyPage(
              imagePath: AssetsManager.ordersIcon,
              title: 'No orders has been placed yet',
              subTitle: "",
              buttonText: "Shop now",
            )
          : ListView.separated(
              itemCount: ordersProvider.getOrders.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 2,
                    vertical: 6,
                  ),
                  child: OrdersWidgetFree(
                    orderModel: ordersProvider.getOrders[index],
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return Divider();
              },
            ),
      // FutureBuilder<List<OrderModel>>(
      //   future: ordersProvider.fetchOrders(),
      //   builder: (context, snapshot) {
      //     if (snapshot.connectionState == ConnectionState.waiting) {
      //       return Center(child: CircularProgressIndicator(color: Colors.blue));
      //     } else if (snapshot.hasError) {
      //       return Center(
      //         child: CustomText(
      //           text: "An error has been occures ${snapshot.error}",
      //           fontSize: 20,
      //           fontWeight: FontWeight.bold,
      //         ),
      //       );
      //     } else if (!snapshot.hasData || ordersProvider.getOrders.isEmpty) {
      //       return EmptyPage(
      //         imagePath: AssetsManager.ordersIcon,
      //         title: 'No orders has been placed yet',
      //         subTitle: "",
      //         buttonText: "Shop now",
      //       );
      //     }
      //     return ListView.separated(
      //       itemCount: snapshot.data!.length,
      //       itemBuilder: (context, index) {
      //         return Padding(
      //           padding: EdgeInsets.symmetric(horizontal: 2, vertical: 6),
      //           child: OrdersWidgetFree(
      //             orderModel: ordersProvider.getOrders[index],
      //           ),
      //         );
      //       },
      //       separatorBuilder: (context, index) {
      //         return Divider();
      //       },
      //     );
      //   },
      // ),
    );
  }
}

import 'package:e_commerce_and_admin_app/models/order_model.dart';
import 'package:e_commerce_and_admin_app/providers/orders_provider.dart';
import 'package:e_commerce_and_admin_app/services/my_app_method.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OrdersWidgetFree extends StatefulWidget {
  const OrdersWidgetFree({super.key, required this.orderModel});
  final OrderModel orderModel;
  @override
  State<OrdersWidgetFree> createState() => _OrdersWidgetFreeState();
}

class _OrdersWidgetFreeState extends State<OrdersWidgetFree> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final orderProvider = Provider.of<OrdersProvider>(context, listen: false);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(12),
            child: FancyShimmerImage(
              imageUrl: widget.orderModel.imageUrl,
              height: size.width * .25,
              width: size.width * .25,
            ),
          ),
          SizedBox(width: 10),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: CustomText(
                          text: widget.orderModel.productTitle,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          maxLines: 2,
                        ),
                      ),
                      IconButton(
                        onPressed: () async {
                          try {
                            await orderProvider.deleteOrder(
                              orderId: widget.orderModel.orderId,
                            );
                          } catch (e) {
                            MyAppMethod.showErrorOrWarningDialog(
                              context: context,
                              title: e.toString(),
                              function: () {},
                            );
                          }
                        },
                        icon: Icon(Icons.clear, color: Colors.red, size: 22),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      CustomText(
                        text: "Price: ",
                        fontSize: 15,

                        fontWeight: FontWeight.bold,
                      ),
                      Flexible(
                        child: CustomText(
                          text: "${widget.orderModel.price}\$",
                          fontSize: 15,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  CustomText(
                    text: 'Qty: ${widget.orderModel.quantity}',
                    fontSize: 15,
                  ),
                  SizedBox(height: 5),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

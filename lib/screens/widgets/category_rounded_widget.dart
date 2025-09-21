import 'package:e_commerce_and_admin_app/screens/search_screen.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CategoryRoundedWidget extends StatelessWidget {
  const CategoryRoundedWidget({
    super.key,
    required this.image,
    required this.name,
  });
  final String image, name;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, SearchScreen.routName, arguments: name);
      },
      child: Column(
        children: [
          Image.asset(image, width: 50, height: 50),
          SizedBox(height: 15),
          CustomText(text: name, fontSize: 14, fontWeight: FontWeight.bold),
        ],
      ),
    );
  }
}

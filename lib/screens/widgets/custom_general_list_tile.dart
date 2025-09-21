import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';

class CustomGeneralListTile extends StatelessWidget {
  const CustomGeneralListTile({
    super.key,
    required this.imagePath,
    required this.text,
    required this.function,
  });
  final String imagePath, text;
  final Function function;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        function();
      },
      contentPadding: EdgeInsets.zero,
      leading: Image.asset(imagePath, height: 30),
      title: CustomText(text: text),
      trailing: Icon(IconlyLight.arrowRight2),
    );
  }
}

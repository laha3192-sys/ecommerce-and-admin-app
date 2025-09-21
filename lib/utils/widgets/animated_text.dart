import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class AnimatedText extends StatelessWidget {
  const AnimatedText({
    super.key,
    this.fontSize = 20,
    required this.appBarText,
    this.baseColor = Colors.black,
    this.highlightColor = Colors.black,
  });
  final double fontSize;
  final String appBarText;
  final Color baseColor, highlightColor;
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      period: Duration(seconds: 5),
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: CustomText(
        text: appBarText,
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

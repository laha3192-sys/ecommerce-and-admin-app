import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.fontSize = 18,
    this.fontWeight = FontWeight.normal,
    this.fontStyle = FontStyle.normal,
    this.textOverflow,
    this.color,
    this.textDecoration = TextDecoration.none,
    this.maxLines,
  });
  final String text;
  final Color? color;
  final double fontSize;
  final FontWeight fontWeight;
  final FontStyle fontStyle;
  final TextOverflow? textOverflow;
  final TextDecoration textDecoration;
  final int? maxLines;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        fontStyle: fontStyle,
        overflow: textOverflow,
        decoration: textDecoration,
        color: color,
      ),
    );
  }
}

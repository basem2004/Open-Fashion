import 'dart:math';

import 'package:flutter/material.dart';
class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.size=16,
    this.color=Colors.white,
    this.fontWeight=FontWeight.normal,
    this.max=1,
    this.height=1,
    this.spacing=1,
  });
  final String text;
  final double size;
  final Color color;
  final FontWeight fontWeight;
  final int max;
  final double height;
  final double spacing;
  @override
  Widget build(BuildContext context) {
    return Text(text,
      maxLines: max,
      style: TextStyle(
        letterSpacing: spacing,
        fontSize: size,
        color: color,
        fontWeight: fontWeight,
        fontFamily: "TenorSans",
        height: height,
        overflow: TextOverflow.ellipsis,
      )
        ,);
  }
}

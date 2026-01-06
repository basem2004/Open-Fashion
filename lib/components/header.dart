import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../core/appColors.dart';
import 'custom_text.dart';
class Header extends StatelessWidget {
  const Header({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(20),
        Center(child: CustomText(
          text: title.toUpperCase(),
          color: AppColors.primary,
          size: 25,
          spacing: 10,
        )),
        Gap(10),
        Image.asset("assets/svgs/line.png",width: 190,color: Colors.black,),
        Gap(20),
      ],
    );
  }
}

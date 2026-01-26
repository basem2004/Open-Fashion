import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../screens/place_order.dart';
import 'custom_text.dart';

class ShippingMothod extends StatelessWidget {
  const ShippingMothod({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ///// shipping method
        CustomText(
          text: "Shipping Method".toUpperCase(),
          color: Colors.black38,
          size: 16,
        ),
        Gap(20),
        customContainer(
          "Pickup at store",
          Icons.keyboard_arrow_down_sharp,
          true,
        ),
        Gap(50),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/custom_appbar.dart';
import 'package:open_fashion/components/custom_text.dart';
import 'package:open_fashion/components/header.dart';

import '../components/custom_button.dart';
import '../core/appColors.dart';
import 'add_address.dart';

class PlaceOrder extends StatelessWidget {
  const PlaceOrder({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.description,
    required this.qty,
    required this.total,
  });
  final String image;
  final String name;
  final int price;
  final String description;
  final int qty;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppbar(isBlackk: false),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Header(title: "Checkout"),
            CustomText(text: "Shipping adress".toUpperCase(),color:Colors.black38,size: 16,),
            Gap(15),
            ///// address flow
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(text: "Iris Watson".toUpperCase(),color:Colors.black,size: 20,),
                          Gap(15),
                          CustomText(text: "606-3727 Ullamcorper. Street".toUpperCase(),color:Colors.black54,size: 16,),
                          Gap(10),
                          CustomText(text: "Roseville NH 11523".toUpperCase(),color:Colors.black54,size: 16,),
                          Gap(10),
                          CustomText(text: "(786) 713-8616".toUpperCase(),color:Colors.black54,size: 16,),
                        ],

                      ),
                      Icon(Icons.arrow_forward_ios_rounded,color: Colors.grey,),
                    ],
                  ),
                  Gap(20),
                  GestureDetector(
                    onTap:(){
                      Navigator.push(context, MaterialPageRoute(builder: (c) => AddAddress()));
                    } ,
                      child: customContainer("Add shipping adress",Icons.add,false)
                  ),
                ],
              ),
            ),
            Gap(40),
            ///// shipping method
            CustomText(text: "Shipping Method".toUpperCase(),color:Colors.black38,size: 16,),
            Gap(20),
            customContainer("Pickup at store",Icons.keyboard_arrow_down_sharp,true),

            Gap(50),
            ///// Payment method
            CustomText(text: "Payment method".toUpperCase(),color:Colors.black38,size: 16,),
            Gap(20),
            customContainer("select payment method",Icons.keyboard_arrow_down_sharp,false),


            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(text: "Total", color: AppColors.primary),
                CustomText(text: "\$ ${total}", color: Colors.red.shade200),
              ],
            ),
            Gap(20),
            Button(isSvgg: true, title: "Checkout", onTap: () {}),
            Gap(26),





          ],
        ),
      ),
    );
  }
}

Widget customContainer(text,icon,isFree){
  return Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(horizontal: 20,vertical: 13),
    decoration: BoxDecoration(
      color: Colors.grey.shade100,
      borderRadius: BorderRadius.circular(100),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(text: text,color: Colors.black,),
        Spacer(),
        isFree?CustomText(text: "FREE",color: Colors.black,):SizedBox.shrink(),
        Gap(15),
        Icon(icon)
      ],
    ),
  );
}

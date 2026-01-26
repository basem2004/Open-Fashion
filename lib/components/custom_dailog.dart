import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import 'custom_button.dart';
import 'custom_text.dart';
class CustomDailog extends StatelessWidget {
  const CustomDailog({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: 480,
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                  onTap: ()=>Navigator.pop(context),
                  child: Icon(CupertinoIcons.clear)
              ),
            ),
            Gap(20),
            CustomText(
              text: "Payment success".toUpperCase(),
              color: Colors.black,
              size: 19,
            ),
            Gap(30),
            SvgPicture.asset("assets/pop/done.svg",width: 60,),
            Gap(20),
            CustomText(
              text: "Your payment was success",
              color: Colors.black,
              size: 15,
            ),
            Gap(5),
            CustomText(
              text: "Payment ID 15263541",
              color: Colors.black,
              size: 15,
            ),
            Gap(20),
            Image.asset("assets/svgs/line.png",color: Colors.black,width: 120,),
            Gap(20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset("assets/pop/emogi1.svg"),
                Gap(20),
                SvgPicture.asset("assets/pop/emogi2.svg"),
                Gap(20),
                SvgPicture.asset("assets/pop/emogi3.svg"),

              ],
            ),
            Spacer(),
            Row(
              children: [
                Expanded(
                  child: Button(isSvgg: false, title: "Submit", onTap: (){
                    Navigator.pop(context);
                    Navigator.pop(context);
                    Navigator.pop(context);
                  }),
                ),
                Gap(20),
                Expanded(
                  child: Button(isSvgg: false, title: "Cancel", onTap: (){
                    Navigator.pop(context);
                  }),
                ),
              ],
            ),



          ],
        ),
      ),
    );
  }
}

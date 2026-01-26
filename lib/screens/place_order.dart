import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/address_info.dart';
import 'package:open_fashion/components/cart_widget.dart';
import 'package:open_fashion/components/custom_appbar.dart';
import 'package:open_fashion/components/custom_dailog.dart';
import 'package:open_fashion/components/custom_text.dart';
import 'package:open_fashion/components/header.dart';
import 'package:open_fashion/components/shipping_method.dart';

import '../components/custom_button.dart';
import '../core/appColors.dart';
import 'add_address.dart';
import 'add_card.dart';

class PlaceOrder extends StatefulWidget {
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
  State<PlaceOrder> createState() => _PlaceOrderState();
}

class _PlaceOrderState extends State<PlaceOrder> {
  dynamic _savedAddress;
  dynamic _savedCard;
  late int selectedQty;
  @override
  void initState() {
    selectedQty =widget.qty;
    super.initState();
  }

  void _openAddress(context) async {
    final addressData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => AddAddress()),
    );
    if (addressData != null) {
      setState(() {
        _savedAddress = addressData;
      });
    }
  }

  void _aditAddress() async{
    final newAddress = await Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => AddAddress(
          editData: _savedAddress
      )),
    );
    if (newAddress != null) {
      setState(() {
        _savedAddress = newAddress;
      });
    }
  }

  void _openCard () async{
    final cardData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => AddCard()),
    );
    if (cardData != null) {
      setState(() {
        _savedCard = cardData;
      });
    }
}
  void _aditCrad() async{
    Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => AddCard(
          editData: _savedCard
      )),
    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppbar(isBlackk: false),
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              //////Header
              const Header(title: "Checkout"),

              ///// address flow
              _savedCard != null&& _savedAddress != null? SizedBox.shrink():CustomText(
                text: "Shipping adress".toUpperCase(),
                color: Colors.black38,
                size: 16,
              ),
              Gap(15),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    _savedAddress != null
                        ? AddressInfo(
                          savedAddress: _savedAddress,
                          onTap: _aditAddress,
                    )
                        : SizedBox.shrink(),
                    Gap(20),
                    _savedAddress == null
                        ? GestureDetector(
                            onTap: () {
                              _openAddress(context);
                            },
                            child: customContainer(
                              "Add shipping adress",
                              Icons.add,
                              false,
                            ),
                          )
                        : SizedBox.shrink(),
                  ],
                ),
              ),
              Gap(10),

              ///// shipping method
              _savedCard != null&& _savedAddress != null? SizedBox.shrink(): ShippingMothod(),

              ///// Payment method
              _savedCard != null&& _savedAddress != null? SizedBox.shrink():CustomText(
                text: "Payment method".toUpperCase(),
                color: Colors.black38,
                size: 16,
              ),
              _savedCard != null&& _savedAddress != null? SizedBox.shrink():Gap(20),
              _savedCard!= null ? Column(
                children: [
                  Divider(color: Colors.grey.shade300,),
                  Gap(20),
                  GestureDetector(
                    onTap: _aditCrad,
                    child: Row(
                      children: [
                        SvgPicture.asset("assets/svgs/Mastercard.svg",width: 40,),
                        Gap(10),
                        CustomText(text: "Master Card ending",color: Colors.black,size: 15,),
                        Gap(10),
                        CustomText(text: "••• ${_savedCard['number'].toString().substring(_savedCard['number'].length - 2)}",color: Colors.black,size: 15,),
                        Spacer(),
                        SvgPicture.asset("assets/svgs/arrow.svg"),
                    
                      ],
                    ),
                  ),
                  Gap(20),
                  Divider(color: Colors.grey.shade300,),
                ],
              ) : GestureDetector(
                onTap: _openCard,
                child: customContainer(
                  "select payment method",
                  Icons.keyboard_arrow_down_sharp,
                  false,

                ),
              ),

              ////// card widget
              Gap(20),
              _savedCard == null&& _savedAddress == null? SizedBox.shrink():CartWidget(
                  image: widget.image,
                  name: widget.name,
                  price: widget.price,
                  description: widget.description,
                  qty: widget.qty,
                  onChanged: (qty){
                    setState(() {
                      selectedQty=qty;
                    });
                  },

              ),
              ///////ending
              Gap(100),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(text: "Total", color: AppColors.primary),
                  CustomText(
                    text: "\$ ${widget.price*selectedQty}",
                    color: Colors.red.shade200,
                  ),
                ],
              ),
              Gap(20),
              ///////place order and dailog
              Button(isSvgg: true, title: "Place order", onTap: () {
                showDialog(
                  barrierDismissible: false,
                  context: context,
                  builder: (context){
                  return Dialog(
                    child: CustomDailog(),
                  );
                }
                );
              }),
              Gap(70),
            ],
          ),
        ),
      ),
    );
  }
}

Widget customContainer(text, icon, isFree) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 13),
    decoration: BoxDecoration(
      color: Colors.grey.shade100,
      borderRadius: BorderRadius.circular(100),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(text: text, color: Colors.black),
        Spacer(),
        isFree
            ? CustomText(text: "FREE", color: Colors.black)
            : SizedBox.shrink(),
        Gap(15),
        Icon(icon),
      ],
    ),
  );
}

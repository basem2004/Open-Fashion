import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:gap/gap.dart';

import '../components/custom_appbar.dart';
import '../components/custom_button.dart';
import '../components/header.dart';
class AddCard extends StatefulWidget {
  const AddCard({super.key, this.editData});
  final dynamic editData;
  @override
  State<AddCard> createState() => _AddCardState();
}

class _AddCardState extends State<AddCard> {
  String cardNumber = '';
  String expiryDate = '';
  String cardName = '';
  String cvvCode = '';
  bool isShow = false;

  final _key = GlobalKey<FormState>();

  @override
  void initState() {
    if(widget.editData != null){
      cardNumber = widget.editData['number'];
      expiryDate = widget.editData['date'];
      cardName = widget.editData['name'];
      cvvCode = widget.editData['cvv'];

    }
    super.initState();
  }

    @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(isBlackk: false),
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Padding(
        
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              Header(title: "Payment method"),
              Gap(13),
        
        
              ///////VISA
        
              CreditCardWidget(
                cardNumber: cardNumber,
                expiryDate: expiryDate,
                cardHolderName: cardName,
                cvvCode: cvvCode,
                showBackView: isShow,
                onCreditCardWidgetChange: (v){},
                cardBgColor: Colors.black,
                isHolderNameVisible: true,
              ),
        
              //////FORM
              CreditCardForm(
                  cardNumber: cardNumber,
                  expiryDate: expiryDate,
                  cardHolderName: cardName,
                  cvvCode: cvvCode,
                  isCardHolderNameUpperCase: true,
                  onCreditCardModelChange: onCreditCardModelChange,
                  formKey: _key,
              ),
              Gap(50),
              Button(isSvgg: true, title: "Add Card", onTap: () {
                if(_key.currentState!.validate()){
                  final data={
                    'number': cardNumber,
                    'date': expiryDate,
                    'name': cardName,
                    'cvv': cvvCode,
                  };
                  Navigator.pop(context, data);
                  }
                }


              ),
              Gap(70),
        
            ],
          ),
        
        ),
      )
    );
  }

  void onCreditCardModelChange(CreditCardModel data){
      setState(() {
        cardNumber = data.cardNumber;
        expiryDate = data.expiryDate;
        cardName = data.cardHolderName;
        cvvCode = data.cvvCode;
        isShow = data.isCvvFocused;

      });
  }
}

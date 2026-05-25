import 'package:ecommerce/app/components/button_component.dart';
import 'package:ecommerce/app/components/form_components.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/app/modules/checkout/controller/controller.dart';
import 'package:ecommerce/app/modules/checkout/view/step2.dart';
import 'package:flutter/material.dart';

import '../../../../utils/colors.dart';
import '../../../components/space.dart';

class Step1 extends StatefulWidget {
  const Step1({super.key});

  @override
  State<Step1> createState() => _Step1State();
}

class _Step1State extends State<Step1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: TextComponents(txt: "Checkout",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 20),
        backgroundColor: Colors.transparent,
      ),
      body:SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TextComponents(txt: "Step:1",family: "Bold",),
            ],
          ),
          ProgressBar(stepActuel: 1,),
          h(20),
          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextComponents(txt: "Shipping Address",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 22,),
            ],
          ),
          h(20),
          TextComponents(txt: "Name",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18,),
          h(10),
          FormComponents(textInputType: TextInputType.name,hide: false,),
          h(20),
          TextComponents(txt: "Town/City",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18,),
          h(10),
          Container(
            padding: EdgeInsets.only(left: 20,right: 10),
            width: MediaQuery.of(context).size.width,
            height: 55,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black45),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Center(
              child: DropdownButton(
                isExpanded: true,
                value: selectedValue,
                borderRadius: BorderRadius.circular(20),
                items: Town.map((String item){
                  return DropdownMenuItem<String>(
                      value: item,
                      child: Text(item));
                }).toList(),
                onChanged: (value){
                  setState(() {
                    selectedValue=value!;
                  });
                },),
            ),
          ),
          h(20),
          TextComponents(txt: "Postal Code",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18,),
          h(10),
          FormComponents(textInputType: TextInputType.number,hide: false,),
          h(20),
          TextComponents(txt: "District",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18,),
          h(10),
          Container(
            padding: EdgeInsets.only(left: 20,right: 10),
            width: MediaQuery.of(context).size.width,
            height: 55,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black45),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Center(
              child: DropdownButton(
                isExpanded: true,
                value: selectedDistrict,
                borderRadius: BorderRadius.circular(20),
                items: District.map((String item){
                  return DropdownMenuItem<String>(
                      value: item,
                      child: Text(item));
                }).toList(),
                onChanged: (value){
                  setState(() {
                    selectedValue=value!;
                  });
                },),
            ),
          ),
          h(20),
          TextComponents(txt: "Phone",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18,),
          h(10),
          FormComponents(textInputType: TextInputType.number,hide: false,),
          h(40),
          InkWell(
              onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) =>Step2(),));
              },
              child: ButtonCompenent(textButton: "Next",buttonColor: mainColor,)
          ),
        ],  
        ),
      ),
    );
  }
}

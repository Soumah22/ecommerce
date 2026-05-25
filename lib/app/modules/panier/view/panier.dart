import 'package:ecommerce/app/components/button_component.dart';
import 'package:ecommerce/app/modules/checkout/view/step1.dart';
import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';

import '../../../components/space.dart';
import '../../../components/text_component.dart';
import '../controller/controller.dart';

class Panier extends StatefulWidget {
  const Panier({super.key});

  @override
  State<Panier> createState() => _PanierState();
}

class _PanierState extends State<Panier> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          centerTitle: true,
          title: TextComponents(txt: "My Cart",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 20,),
          actions: [
            Stack(
              children: [
                Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: orangeColor2
                    ),
                    child: Icon(Icons.shopping_cart,size: 30,)),
                Positioned(
                  right:2,
                    top: 0,
                    child: Container(
                      height: 18,width: 18,
                      decoration: BoxDecoration(
                      color: orangeColor,
                      borderRadius: BorderRadius.circular(10),
                  ),
                      child: Center(
                        child: TextComponents(txt: "3",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 13,),
                      ),
                )
                )
              ],
            ),
            w(13)
          ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            h(20),
            CustomProductBox("Man's T-shirt","Classic crew neck\ndesign","Tk 600"),
            CustomProductBox("Man's Jeans","Classic crew neck\ndesign","Tk 900"),
            CustomProductBox("Kids Shoes","Classic crew neck\ndesign","Tk 800"),
            h(60),

            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextComponents(txt: "Sub Total:",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18,),
                TextComponents(txt: "Tk 2300",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18,),
              ],
            ),
            h(20),
            InkWell(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) =>Step1(),));
              },
                child: ButtonCompenent(textButton: "Checkout",buttonColor: mainColor,)
            ),
          ],
        ),
      ),
    );
  }
}

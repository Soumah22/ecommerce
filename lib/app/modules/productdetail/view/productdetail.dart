import 'package:ecommerce/app/components/button_component.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:flutter/material.dart';


import '../../../../utils/colors.dart';
import '../../../components/space.dart';
import '../../productpage/controller/controller.dart';
import '../controller/controller.dart';

class Productdetail extends StatefulWidget {
  const Productdetail({super.key});

  @override
  State<Productdetail> createState() => _ProductdetailState();
}

class _ProductdetailState extends State<Productdetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
          centerTitle: true,
          title: TextComponents(txt: "Product Details",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 20,),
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
          ),
          ),
      ],
      ),
            w(13)
          ],
      ),
      body: SingleChildScrollView(
          padding: EdgeInsets.all(15),
        child: Column(
          children: [
            Container(

              height: 250,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: grisColor2,
              ),
            ),
            h(20),
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 15,
                  width: 15,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    border: Border.all(color: mainColor),
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                w(5),
                Container(
                  height: 10,
                  width: 10,
                  decoration: BoxDecoration(
                    color: mainColor,
                    border: Border.all(color: mainColor),
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                w(5),
                Container(
                  height: 10,
                  width: 10,
                  decoration: BoxDecoration(
                    color: mainColor,
                    border: Border.all(color: mainColor),
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ],
            ),
            h(15),
            Row(mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(Icons.star,color: orangeColor,size: 17,),
                w(1),
                Icon(Icons.star,color: orangeColor,size: 17,),
                w(1),
                Icon(Icons.star,color: orangeColor,size: 17,),
                w(1),
                Icon(Icons.star,color: orangeColor,size: 17,),
                w(1),
                Icon(Icons.star,color: orangeColor,size: 17,),
                w(5),
                TextComponents(txt: "(20 Reviews)",sizetxt: 15,),
              ],
            ),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextComponents(txt: "Mans T-shirt",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 25,),
                Row(
                  children: [
                    Container(
                      height: 38,
                      width: 38,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: homeBg,
                      ),
                      child: Icon(Icons.favorite_outline_sharp,color: mainColor,),
                    ),
                    w(8),
                    Container(
                      height: 38,
                      width: 38,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: homeBg,
                      ),
                      child: Icon(Icons.share,color: mainColor,),
                    ),
                  ],
                ),
              ],
            ),
            h(15),
            TextComponents(txt: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",family: "bold",sizetxt: 14,),
            h(20),
            Row(
              children: [
                Text("Tk 900",style: TextStyle(
                  fontFamily: 'Regular',
                  fontSize: 14,
                  decoration: TextDecoration.lineThrough,
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
                ),
                w(10),
                TextComponents(txt: "Tk 600",fwtxt: FontWeight.bold,family: 'Bold',sizetxt: 20,),
              ],
            ),
            h(15),
            Divider(color: Colors.grey),
            h(20),
            Row(mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TextComponents(txt: "Select Size",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18,),
              ],
            ),
        h(15),
        Row(
          children: [
            InkWell(
              onTap: (){
                setState(() {
                  Size1=true;
                  Size2=false;
                  Size3=false;
                  Size4=false;
                  Size5=false;
                  Size6=false;
                });
              },
              child: Container(
                padding: EdgeInsets.only(left: 12,right: 12),
                height: 40,
                decoration: BoxDecoration(
                  color: Size1? mainColor : Colors.transparent,
                  border: Border.all(color: Size1? mainColor : grisColor2),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: TextComponents(txt: "S",colortxt: Size1? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bold',),
                ),
              ),
            ),
            w(15),
            InkWell(
              onTap: (){
                setState(() {
                  Size1=false;
                  Size2=true;
                  Size3=false;
                  Size4=false;
                  Size5=false;
                  Size6=false;
                });
              },
              child: Container(
                padding: EdgeInsets.only(left: 12,right: 12),
                height: 40,
                decoration: BoxDecoration(
                  color: Size2? mainColor : Colors.transparent,
                  border: Border.all(color: Size2? mainColor : grisColor2),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: TextComponents(txt: "M",colortxt: Size2? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bold',),
                ),
              ),
            ),
            w(15),
            InkWell(
              onTap: (){
                setState(() {
                  Size1=false;
                  Size2=false;
                  Size3=true;
                  Size4=false;
                  Size5=false;
                  Size6=false;
                });
              },
              child: Container(
                padding: EdgeInsets.only(left: 12,right: 12),
                height: 40,
                decoration: BoxDecoration(
                  color: Size3? mainColor : Colors.transparent,
                  border: Border.all(color: Size3? mainColor : grisColor2),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: TextComponents(txt: "L",colortxt: Size3? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bold',),
                ),
              ),
            ),
            w(15),
            InkWell(
              onTap: (){
                setState(() {
                  Size1=false;
                  Size2=false;
                  Size3=false;
                  Size4=true;
                  Size5=false;
                  Size6=false;
                });
              },
              child: Container(
                padding: EdgeInsets.only(left: 12,right: 12),
                height: 40,
                decoration: BoxDecoration(
                  color: Size4? mainColor : Colors.transparent,
                  border: Border.all(color: Size4? mainColor : grisColor2),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: TextComponents(txt: "XL",colortxt: Size4? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bold',),
                ),
              ),
            ),
            w(15),
            InkWell(
              onTap: (){
                setState(() {
                  Size1=false;
                  Size2=false;
                  Size3=false;
                  Size4=false;
                  Size5=true;
                  Size6=false;
                });
              },
              child: Container(
                padding: EdgeInsets.only(left: 12,right: 12),
                height: 40,
                decoration: BoxDecoration(
                  color: Size5? mainColor : Colors.transparent,
                  border: Border.all(color: Size5? mainColor : grisColor2),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: TextComponents(txt: "XXL",colortxt: Size5? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bold',),
                ),
              ),
            ),
            w(15),
            InkWell(
              onTap: (){
                setState(() {
                  Size1=false;
                  Size2=false;
                  Size3=false;
                  Size4=false;
                  Size5=false;
                  Size6=true;
                });
              },
              child: Container(
                padding: EdgeInsets.only(left: 12,right: 12),
                height: 40,
                decoration: BoxDecoration(
                  color: Size6? mainColor : Colors.transparent,
                  border: Border.all(color: Size6? mainColor : grisColor2),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: TextComponents(txt: "XXXL",colortxt: Size6? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bold',),
                ),
              ),
            ),
          ],
        ),
            h(20),
            Row(mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TextComponents(txt: "Select Color",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18,),
              ],
            ),
            h(15),
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.brown,
                  radius: 14,
                ),
                w(15),

                CircleAvatar(
                  backgroundColor: Colors.grey,
                  radius: 14,
                ),
                w(15),

                CircleAvatar(
                  backgroundColor: Colors.blue,
                  radius: 14,
                ),
                w(15),

                CircleAvatar(
                  backgroundColor: Colors.green,
                  radius: 14,
                ),
                w(15),

                CircleAvatar(
                  backgroundColor: Colors.orange,
                  radius: 14,
                ),
                w(15),

                CircleAvatar(
                  backgroundColor: Colors.red,
                  radius: 14,
                ),
              ],
            ),
            h(40),
        Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: (){
                setState(() {
                  Opt1=true;
                  Opt2=false;
                  Opt3=false;
                });
              },
              child: Container(
                padding: EdgeInsets.only(left: 16,right: 16),
                height: 40,
                decoration: BoxDecoration(
                  color: Opt1? mainColor : Colors.transparent,
                  border: Border.all(color: Opt1? mainColor : Colors.transparent),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: TextComponents(txt: "Description",colortxt: Opt1? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bold',),
                ),
              ),
            ),
            InkWell(
              onTap: (){
                setState(() {
                  Opt1=false;
                  Opt2=true;
                  Opt3=false;
                });
              },
              child: Container(
                padding: EdgeInsets.only(left: 16,right: 16),
                height: 40,
                decoration: BoxDecoration(
                  color: Opt2? mainColor : Colors.transparent,
                  border: Border.all(color: Opt2? mainColor : Colors.transparent),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: TextComponents(txt: "Review",colortxt: Opt2? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bold',),
                ),
              ),
            ),
            InkWell(
              onTap: (){
                setState(() {
                  Opt1=false;
                  Opt2=false;
                  Opt3=true;
                });
              },
              child: Container(
                padding: EdgeInsets.only(left: 16,right: 16),
                height: 40,
                decoration: BoxDecoration(
                  color: Opt3? mainColor : Colors.transparent,
                  border: Border.all(color: Opt3? mainColor : Colors.transparent),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: TextComponents(txt: "Return Policy",colortxt: Opt3? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bold',),
                ),
              ),
            ),
            ],
            ),
            h(20),
            TextComponents(txt: '"Elevate your style and embrace your inner confidence with our "Be Bold" Graphic Tee. Crafted from premium, lightweight cotton blend fabric, this tee offers a comfortable and breathable fit, perfect for both casual and adventurous endeavors."',family: "bold",sizetxt: 14,),
            h(20),
            Row(mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TextComponents(txt: "Features",family: "bold",sizetxt: 17,),
              ],
            ),
            h(20),
            Row(mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TextComponents(txt: ". Premium quality cotton material\n. Vibrant mountain landscape graphic\n· Classic crew neck design \n. Relaxed fit for all-day comfort \n. Available in multiple sizes",family: "bold",sizetxt: 14,),
              ],
            ),
            h(40),
            ButtonCompenent(textButton: "Add to cart",buttonColor: mainColor,),
            h(40),
            Row(mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TextComponents(txt: "You might also like",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18,),
              ],
            ),
            h(18),
            Wrap(
                spacing: 8,
                runSpacing: 30,
                children: List.generate(2, (index){
                  return Container(
                    width: (MediaQuery.of(context).size.width/2)-20,
                    child: ProductBox("Panjabi","(13 reviews)","TK 1500","TK 1900",context),
                  );
                }
                )
            )
          ],
        ),
      )
    );
  }
}

import 'package:ecommerce/app/components/space.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/app/modules/account/view/account.dart';
import 'package:ecommerce/app/modules/filtre/view/filter.dart';
import 'package:ecommerce/app/modules/panier/view/panier.dart';
import 'package:ecommerce/app/modules/productpage/controller/controller.dart';
import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';

class Productpage extends StatefulWidget {
  const Productpage({super.key});

  @override
  State<Productpage> createState() => _ProductpageState();
}

class _ProductpageState extends State<Productpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        toolbarHeight: 30,
      ),
      body: SingleChildScrollView(
          padding: EdgeInsets.all(15),
          child: Column(
         children: [
           Row( mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
               Container(
               padding: EdgeInsets.only(right: 20,left: 20,top: 10),
               height: 60,
               width: MediaQuery.of(context).size.width/1.7,
               decoration: BoxDecoration(
                 color: grisColor,
                 borderRadius: BorderRadius.circular(400),
               ),
               child: TextFormField(
                 decoration: InputDecoration(
                   suffixIcon: Icon(Icons.search,size: 30,),
                   hintText: "Search your product",
                   hintStyle: TextStyle(color: Colors.grey,fontFamily: 'Bold',fontWeight: FontWeight.bold),
                   border: InputBorder.none
                 ),
               ),
             ),
               InkWell(
                 onTap: (){
                   Navigator.push(context, MaterialPageRoute(builder: (context)=>Panier(),));
                 },
                 child: CircleAvatar(
                   backgroundColor: grisColor,
                   radius: 30,
                   child: Center(
                     child: Icon(Icons.shopping_bag_outlined,size: 30,),
                   ),
                 ),
               ),
               InkWell(
                 onTap: (){
                   Navigator.push(context, MaterialPageRoute(builder: (context)=>Account(),));
                 },
                 child: CircleAvatar(
                   backgroundColor: grisColor,
                   radius: 30,
                   child: Center(
                     child: Icon(Icons.person,size: 30,),
                   ),
                 ),
               ),
           ],
           ),
           h(40),
           Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: (){
                      setState(() {
                        isMan=true;
                        isKids=false;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(left: 30,right: 30),
                      height: 40,
                      decoration: BoxDecoration(
                        color: isMan? mainColor : Colors.transparent,
                        border: Border.all(color: mainColor),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Center(
                        child: TextComponents(txt: "Man",colortxt: isMan? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bold',),
                      ),
                    ),
                  ),
                  w(20),
                  InkWell(
                    onTap: (){
                      setState(() {
                        isMan=false;
                        isKids=true;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(left: 30,right: 30),
                      height: 40,
                      decoration: BoxDecoration(
                        color: isKids? mainColor : Colors.transparent,
                        border: Border.all(color: mainColor),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Center(
                        child: TextComponents(txt: "Kids",colortxt: isKids? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bolo',),
                      ),
                    ),
                  ),
                ],
              ),
              InkWell(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>Filter(),));
                  },
                  child: Icon(Icons.menu,size: 35,))
            ],
           ),
           h(40),
           Container(
             height: 180,
             width: MediaQuery.of(context).size.width,
             decoration: BoxDecoration(
               borderRadius: BorderRadius.circular(30),
               color: grisColor2,
               //image: DecorationImage(image: AssetImage("assets/images/acceuil.png")),
             ),
           ),
           h(30),
           Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
               TextComponents(txt: "Categories",fwtxt: FontWeight.bold,sizetxt: 19,family: "Bold",),
               TextComponents(txt: "See all",family: "Bold",fwtxt: FontWeight.bold,sizetxt: 19,colortxt: mainColor,),
             ],
           ),
           h(20),
           SingleChildScrollView(
             scrollDirection: Axis.horizontal,
             child: Row(
               children: [

                 CategoryBox("T-shirt",context,"asset/images/acceuil.png"),
                 CategoryBox("Jeans",context,"asset/images/acceuil.png"),
                 CategoryBox("shoe",context,"asset/images/acceuil.png"),
                 CategoryBox("Panjabi",context,"asset/images/acceuil.png"),
                 CategoryBox("Watch",context,"asset/images/acceuil.png"),
               ],
             ),
           ),
           h(30),
          Row(mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextComponents(txt: "All Product",family: 'Bold',fwtxt: FontWeight.bold,sizetxt: 19,),
            ],
          ),
           h(20),
           Wrap(
             spacing: 8,
             runSpacing: 30,
             children: List.generate(6, (index){
               return Container(
                 width: (MediaQuery.of(context).size.width/2)-20,
                 child: ProductBox("Panjabi","(13 reviews)","TK 1500","TK 1900",context),
               );
             }
             )
           )
         ],
        ),
      ),
    );
  }
}

import 'package:ecommerce/app/components/button_component.dart';
import 'package:ecommerce/app/components/space.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/app/modules/categories/view/categoriedetail.dart';
import 'package:ecommerce/app/modules/productdetail/view/productdetail.dart';
import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';

bool isMan=true;
bool isKids=false;


CategoryBox(String ProductName,BuildContext context,String path){
  return InkWell(
    onTap: (){
      Navigator.push(context, MaterialPageRoute(builder: (context) => Categoriedetail(productName: ProductName,),));
    },
    child: Container(
      margin: EdgeInsets.only(right: 20),
      child: Column(
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(path),fit: BoxFit.cover),
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: mainColor,width: 2)
            ),
          ),
          h(15),
          TextComponents(txt: ProductName,fwtxt: FontWeight.bold,family: 'Bold',)
        ],
      ),
    ),
  );
}

ProductBox(String Name, Review, Pricenormal, Pricepromo,BuildContext context){
  return Card(
    color: Colors.white,
    child: Container(
      height: 370,
      child: Column(
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: grisColor2,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(5),topRight: Radius.circular(5)),
            ),
          ),
          h(20),
          TextComponents(txt: Name,fwtxt: FontWeight.bold,family: 'Bold',sizetxt: 18,),
          h(5),
          Container(
            margin: EdgeInsets.only(left: 5,right: 5),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.star,color: Colors.deepOrange,size: 15,),
                    Icon(Icons.star,color: Colors.deepOrange,size: 15,),
                    Icon(Icons.star,color: Colors.deepOrange,size: 15,),
                    Icon(Icons.star,color: Colors.deepOrange,size: 15,),
                    Icon(Icons.star,color: Color(0xFFF2C1A6),size: 15,),
                  ],
                ),
                TextComponents(txt: Review,sizetxt: 13,fwtxt: FontWeight.bold,family: 'Bold',),
              ],
            ),
          ),
          h(15),
          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextComponents(txt: Pricepromo,fwtxt: FontWeight.bold,family: 'Bold',sizetxt: 17,),
              w(10),
              Text(Pricenormal,style: TextStyle(
                fontFamily: 'Regular',
                fontSize: 14,
                decoration: TextDecoration.lineThrough,
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
              ),
            ],
          ),
          h(10),
          InkWell(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Productdetail(),));
                  },
                  child: Container(
                      height: 45,
                      margin: EdgeInsets.only(left: 15,right: 15),
                      child:ButtonCompenent(textButton: "Add to cart",buttonColor: mainColor,)
              )
          ),
        ],
      ),
    ),
  );
}
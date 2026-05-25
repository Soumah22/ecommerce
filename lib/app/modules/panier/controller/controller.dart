import 'package:ecommerce/app/components/space.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';

CustomProductBox(String ProductName,ProductDescrip,ProductPrice){
  return Container(
    margin: EdgeInsets.only(bottom: 20),
    child: Column(
      children: [
        Row(
          children: [
            Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                color: grisColor2,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            w(20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextComponents(txt: ProductName,fwtxt: FontWeight.bold,family: "Bold",sizetxt: 20,),
                      TextComponents(txt: "x",sizetxt: 20,colortxt: Colors.grey,),
                    ],
                  ),
                  TextComponents(txt: ProductDescrip,family: "Regular",sizetxt: 15,),
                  //TextComponents(txt: "design",family: "Regular",sizetxt: 15,),
                  h(20),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextComponents(txt: ProductPrice,fwtxt: FontWeight.bold,family: "Bold",sizetxt: 20,),
                      
                      Row(
                        children: [
                          InkWell(
                            child: Container(
                              height: 25,width: 25,
                              decoration: BoxDecoration(
                                color: homeBg,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Center(
                                child: Icon(Icons.remove,size: 14,),
                              ),
                            ),
                          ),
                          w(10),
                          TextComponents(txt: "01",family: "Bold",fwtxt: FontWeight.bold,sizetxt: 15,),
                          w(10),
                          InkWell(
                            child: Container(
                              height: 25,width: 25,
                              decoration: BoxDecoration(
                                color: homeBg,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Center(
                                child: Icon(Icons.add,size: 14,),
                              ),
                            ),
                          ),
                        ],
                      )

                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        h(15),
        Divider(color: grisColor2,)
      ],
    ),
  );
}
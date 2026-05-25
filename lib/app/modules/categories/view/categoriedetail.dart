import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/app/modules/productpage/controller/controller.dart';
import 'package:flutter/material.dart';

class Categoriedetail extends StatefulWidget {
  String productName;

  Categoriedetail({
    required this.productName
});

  @override
  State<Categoriedetail> createState() => _CategoriedetailState();
}

class _CategoriedetailState extends State<Categoriedetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
       // automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: TextComponents(txt: widget.productName,sizetxt: 17,family: "Bold",fwtxt: FontWeight.bold,),
        toolbarHeight: 38,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 30,
              children: List.generate(6, (index){
                return Container(
                  width: (MediaQuery.of(context).size.width/2)-20,
                  child: ProductBox("Panjabi","(13 reviews)","TK 1500","TK 1900",context),
                );
              }
              ),
            )
          ],
        ),
      ),
    );
  }
}

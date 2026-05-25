import 'package:ecommerce/app/components/button_component.dart';
import 'package:ecommerce/app/components/form_components.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/app/modules/filtre/controller/controller.dart';
import 'package:flutter/material.dart';

import '../../../../utils/colors.dart';
import '../../../components/space.dart';

class Filter extends StatefulWidget {
  const Filter({super.key});

  @override
  State<Filter> createState() => _FilterState();
}

class _FilterState extends State<Filter> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: TextComponents(txt: "Filter",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 20,),
        actions: [
          Icon(Icons.delete_outline_rounded),
          w(15),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextComponents(txt: "Brands",sizetxt: 18, fwtxt: FontWeight.bold,family: "Bold",),
            h(15),
            
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                      InkWell(
                        onTap: (){
                          setState(() {
                            isAllB=true;
                            isNike=false;
                            isBata=false;
                            isAdidas=false;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.only(left: 20,right: 20),
                          height: 40,
                          decoration: BoxDecoration(
                            color: isAllB? mainColor : Colors.transparent,
                            border: Border.all(color: isAllB? mainColor:Colors.black26),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Center(
                            child: TextComponents(txt: "All",colortxt: isAllB? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bold',),
                          ),
                        ),
                      ),
                      w(10),
                      InkWell(
                        onTap: (){
                          setState(() {
                            isAllB=false;
                            isNike=true;
                            isBata=false;
                            isAdidas=false;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.only(left: 20,right: 20),
                          height: 40,
                          decoration: BoxDecoration(
                            color: isNike? mainColor : Colors.transparent,
                            border: Border.all(color: isNike? mainColor:Colors.black26),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Center(
                            child: TextComponents(txt: "Nike",colortxt: isNike? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bolo',),
                          ),
                        ),
                      ),
                      w(10),
                      InkWell(
                        onTap: (){
                          setState(() {
                            isAllB=false;
                            isNike=false;
                            isBata=true;
                            isAdidas=false;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.only(left: 20,right: 20),
                          height: 40,
                          decoration: BoxDecoration(
                            color: isBata? mainColor : Colors.transparent,
                            border: Border.all(color: isBata? mainColor:Colors.black26),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Center(
                            child: TextComponents(txt: "Bata",colortxt: isBata? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bolo',),
                          ),
                        ),
                      ),
                      w(10),
                      InkWell(
                        onTap: (){
                          setState(() {
                            isAllB=false;
                            isNike=false;
                            isBata=false;
                            isAdidas=true;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.only(left: 20,right: 20),
                          height: 40,
                          decoration: BoxDecoration(
                            color: isAdidas? mainColor : Colors.transparent,
                            border: Border.all(color: isAdidas? mainColor:Colors.black26),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Center(
                            child: TextComponents(txt: "Adidas",colortxt: isAdidas? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bolo',),
                          ),
                        ),
                      ),
                ],
              ),
            ),
            h(20),

            TextComponents(txt: "Gender",sizetxt: 18,family: 'Bold',fwtxt: FontWeight.bold,),
            h(15),

            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: (){
                        setState(() {
                          isAllG=true;
                          isMenG=false;
                          isKidsG=false;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.only(left: 20,right: 20),
                        height: 40,
                        decoration: BoxDecoration(
                          color: isAllG? mainColor : Colors.transparent,
                          border: Border.all(color: isAllG? mainColor:Colors.black26),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Center(
                          child: TextComponents(txt: "All",colortxt: isAllG? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bold',),
                        ),
                      ),
                    ),
                    w(10),
                    InkWell(
                      onTap: (){
                        setState(() {
                          isAllG=false;
                          isMenG=true;
                          isKidsG=false;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.only(left: 20,right: 20),
                        height: 40,
                        decoration: BoxDecoration(
                          color: isMenG? mainColor : Colors.transparent,
                          border: Border.all(color: isMenG? mainColor:Colors.black26),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Center(
                          child: TextComponents(txt: "Men",colortxt: isMenG? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bolo',),
                        ),
                      ),
                    ),
                    w(10),
                    InkWell(
                      onTap: (){
                        setState(() {
                          isAllG=false;
                          isMenG=false;
                          isKidsG=true;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.only(left: 20,right: 20),
                        height: 40,
                        decoration: BoxDecoration(
                          color: isKidsG? mainColor : Colors.transparent,
                          border: Border.all(color: isKidsG? mainColor:Colors.black26),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Center(
                          child: TextComponents(txt: "Kids",colortxt: isKidsG? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bolo',),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            h(20),

            TextComponents(txt: "Select Product",sizetxt: 18,family: 'Bold',fwtxt: FontWeight.bold,),
            h(15),
            Container(
              padding: EdgeInsets.only(left: 25,right: 15),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black38),
                borderRadius: BorderRadius.circular(20),
              ),
              child: DropdownButton(
                isExpanded: true,
                value: selectedValue,
                  borderRadius: BorderRadius.circular(20),
                  items: categories.map((String item){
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
            h(20),

            TextComponents(txt: "Select Size",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18),
            h(15),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: (){
                      setState(() {
                        allSize=true;
                        size1=size3=size4=size5=size6=size7=false;
                        size2=false;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(left: 20,right: 20),
                      height: 40,
                      decoration: BoxDecoration(
                        color: allSize? mainColor : Colors.transparent,
                        border: Border.all(color: allSize? mainColor:Colors.black26),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Center(
                        child: TextComponents(txt: "All",colortxt: allSize? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bolo',),
                      ),
                    ),
                  ),
                  w(10),
                  InkWell(
                    onTap: (){
                      setState(() {
                        allSize=false;
                        size1=true;
                        size2=size3=size4=size5=size6=size7=false;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(left: 20,right: 20),
                      height: 40,
                      decoration: BoxDecoration(
                        color: size1? mainColor : Colors.transparent,
                        border: Border.all(color: size1? mainColor:Colors.black26),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Center(
                        child: TextComponents(txt: "5 ln",colortxt: size1? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bolo',),
                      ),
                    ),
                  ),
                  w(10),
                  InkWell(
                    onTap: (){
                      setState(() {
                        allSize=false;
                        size1=size3=size4=size5=size6=size7=false;
                        size2=true;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(left: 20,right: 20),
                      height: 40,
                      decoration: BoxDecoration(
                        color: size2? mainColor : Colors.transparent,
                        border: Border.all(color: size2? mainColor:Colors.black26),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Center(
                        child: TextComponents(txt: "10 ln",colortxt: size2? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bolo',),
                      ),
                    ),
                  ),
                  w(10),
                  InkWell(
                    onTap: (){
                      setState(() {
                        allSize=false;
                        size1=size2=size4=size5=size6=size7=false;
                        size3=true;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(left: 20,right: 20),
                      height: 40,
                      decoration: BoxDecoration(
                        color: size3? mainColor : Colors.transparent,
                        border: Border.all(color: size3? mainColor:Colors.black26),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Center(
                        child: TextComponents(txt: "24.5 ln",colortxt: size3? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bolo',),
                      ),
                    ),
                  ),
                  w(10),
                  InkWell(
                    onTap: (){
                      setState(() {
                        allSize=false;
                        size1=size3=size2=size5=size6=size7=false;
                        size4=true;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(left: 20,right: 20),
                      height: 40,
                      decoration: BoxDecoration(
                        color: size4? mainColor : Colors.transparent,
                        border: Border.all(color: size4? mainColor:Colors.black26),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Center(
                        child: TextComponents(txt: "41 ln",colortxt: size4? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bolo',),
                      ),
                    ),
                  ),
                  w(10),
                  InkWell(
                    onTap: (){
                      setState(() {
                        allSize=false;
                        size1=size3=size4=size2=size6=size7=false;
                        size5=true;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(left: 20,right: 20),
                      height: 40,
                      decoration: BoxDecoration(
                        color: size5? mainColor : Colors.transparent,
                        border: Border.all(color: size5? mainColor:Colors.black26),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Center(
                        child: TextComponents(txt: "39/40 ln",colortxt: size5? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bolo',),
                      ),
                    ),
                  ),
                  w(10),
                  InkWell(
                    onTap: (){
                      setState(() {
                        allSize=false;
                        size1=size3=size4=size5=size2=size7=false;
                        size6=true;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(left: 20,right: 20),
                      height: 40,
                      decoration: BoxDecoration(
                        color: size6? mainColor : Colors.transparent,
                        border: Border.all(color: size6? mainColor:Colors.black26),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Center(
                        child: TextComponents(txt: "42 ln",colortxt: size6? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bolo',),
                      ),
                    ),
                  ),
                  w(10),
                  InkWell(
                    onTap: (){
                      setState(() {
                        allSize=false;
                        size1=size3=size4=size5=size6=size2=false;
                        size7=true;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(left: 20,right: 20),
                      height: 40,
                      decoration: BoxDecoration(
                        color: size7? mainColor : Colors.transparent,
                        border: Border.all(color: size7? mainColor:Colors.black26),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Center(
                        child: TextComponents(txt: "43.9 ln",colortxt: size7? Colors.white : Colors.black87,fwtxt: FontWeight.bold,family: 'Bolo',),
                      ),
                    ),
                  ),


                ],
              ),
            ),
            h(20),

            TextComponents(txt: "Price",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18),
            h(15),
            Row(mainAxisAlignment: MainAxisAlignment.spaceAround,crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextComponents(txt: "300Tk",family: "Regular",),
                TextComponents(txt: "1700Tk",family: "Regular",),
                TextComponents(txt: "3500Tk",family: "Regular",),
              ],
            ),
            Slider(
                min: 0,
                max: 100,
                divisions: 2,
                //label: valeurActuelle.round().toString(),
                thumbColor: Colors.white,
                activeColor: mainColor,


                value: valeurActuelle,
                onChanged: (value){
                  setState(() {
                    valeurActuelle=value;
                  });
                }
            ),
            h(20),

            TextComponents(txt: "Select Color",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18),
            h(15),
            Row(
              children: [
                w(40),
                CircleAvatar(
                  backgroundColor: Colors.brown,
                  radius: 12,
                ),
                w(10),

                CircleAvatar(
                  backgroundColor: Colors.grey,
                  radius: 12,
                ),
                w(10),

                CircleAvatar(
                  backgroundColor: Colors.blue,
                  radius: 12,
                ),
                w(10),

                CircleAvatar(
                  backgroundColor: Colors.green,
                  radius: 12,
                ),
                w(10),

                CircleAvatar(
                  backgroundColor: Colors.orange,
                  radius: 12,
                ),
                w(10),

                CircleAvatar(
                  backgroundColor: Colors.red,
                  radius: 12,
                ),
              ],
            ),
            h(40),
            
            ButtonCompenent(textButton: "Filter Now",buttonColor: mainColor,family: "Bold",),
            h(10)
          ]
      ),
      ),
    );
  }
}

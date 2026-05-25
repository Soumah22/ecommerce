import 'package:flutter/material.dart';


class TextComponents extends StatelessWidget{

  Color colortxt;
  double sizetxt;
  FontWeight fwtxt;
  TextAlign aligntxt;
  String txt;
  String family;

  TextComponents({

    required this.txt,
    this.colortxt = Colors.black,
    this.sizetxt = 16,
    this.fwtxt = FontWeight.normal,
    this.aligntxt = TextAlign.left,
    this.family="Regular",
});


  @override
  Widget build(BuildContext context) {
    return Text(txt,style: TextStyle(
      fontFamily: family,
      color: colortxt,
      fontSize:sizetxt,
      fontWeight: fwtxt,
    ),
      textAlign: aligntxt,
      );
  }
  
}
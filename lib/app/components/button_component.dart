import 'package:flutter/material.dart';

class ButtonCompenent extends StatelessWidget{

  String textButton;
  Color buttonColor;
  String family;

  ButtonCompenent({
   required this.textButton,
    this.buttonColor = Colors.white,
    this.family="Regular",
});





  @override
  Widget build(BuildContext context) {
  return Container(
    height: 50,
    width: MediaQuery.of(context).size.width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(7),
      color: buttonColor,
    ),
    child: Center(
      child: Text(textButton,style: TextStyle(
        color: Colors.white,
        fontSize: 17,
        fontFamily: family,
      ) ,),
    ),
  );
  }

}
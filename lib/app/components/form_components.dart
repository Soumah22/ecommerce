import 'package:flutter/material.dart';

class FormComponents extends StatelessWidget {

  TextInputType textInputType;
  bool hide;
  TextEditingController? controller;


  FormComponents({
   this.hide=false,
   this.textInputType=TextInputType.emailAddress,
   this.controller,
});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: textInputType,
      obscureText: hide,
      decoration: InputDecoration(
        suffixIcon:hide? Icon(Icons.remove_red_eye_outlined) : null,
        border: OutlineInputBorder()
      ),
    );
  }
}

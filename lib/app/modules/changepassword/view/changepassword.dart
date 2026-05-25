import 'package:ecommerce/app/components/button_component.dart';
import 'package:ecommerce/app/components/form_components.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/app/components/space.dart';
import 'package:ecommerce/app/modules/congratulation/view/congratulation.dart';
import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';

class Changepassword extends StatefulWidget {
  const Changepassword({super.key});

  @override
  State<Changepassword> createState() => _ChangepasswordState();
}

class _ChangepasswordState extends State<Changepassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(left: 20,right: 20),
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              TextComponents(txt: "Enter New Password",sizetxt: 25,fwtxt: FontWeight.bold,family: "Bold",),
              h(15),
              TextComponents(txt: "Your new password must be different from\nthe previous password you used",aligntxt: TextAlign.center,),
              h(40),
              Row( mainAxisAlignment: MainAxisAlignment.start,
                  children:[
                    TextComponents(txt: "Password",fwtxt: FontWeight.bold,)
                  ]
              ),
              h(10),
              FormComponents(
                hide: true,
                textInputType: TextInputType.visiblePassword,
              ),
              Row( mainAxisAlignment: MainAxisAlignment.start,
                  children:[
                    TextComponents(txt: "Must be a minimum of eight characters",)
                  ]
              ),
              h(20),
              Row( mainAxisAlignment: MainAxisAlignment.start,
                  children:[
                    TextComponents(txt: "Confirm Password",fwtxt: FontWeight.bold,)
                  ]
              ),
              h(10),
              FormComponents(
                hide: true,
                textInputType: TextInputType.visiblePassword,
              ),
              Row( mainAxisAlignment: MainAxisAlignment.start,
                  children:[
                    TextComponents(txt: "Both password must bu match",)
                  ]
              ),
              h(20),
              InkWell(
                  onTap: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Congratulation(),));
                  },
                  child: ButtonCompenent(textButton: "Save",buttonColor: mainColor,))
            ],
          ),
        ),
      ),
    );
  }
}

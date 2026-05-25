import 'package:ecommerce/app/components/button_component.dart';
import 'package:ecommerce/app/components/form_components.dart';
import 'package:ecommerce/app/components/space.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/app/modules/connexion/view/login.dart';
import 'package:ecommerce/app/modules/verifcode/view/verifcode.dart';
import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';

class Forgotpassword extends StatefulWidget {
  const Forgotpassword({super.key});

  @override
  State<Forgotpassword> createState() => _ForgotpasswordState();
}

class _ForgotpasswordState extends State<Forgotpassword> {
  TextEditingController emailController = TextEditingController();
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
              TextComponents(txt: "Forget Password",sizetxt: 25,family: "Bold",),
              h(15),
              TextComponents(txt: "Don't worry! It occurs. Please enter the email address linked with your account",aligntxt: TextAlign.center,),
              h(20),
              Image.asset("assets/images/forgotpassword.png",scale: 1,),
              h(20),
              Row(mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TextComponents(txt: "Email/Phone",fwtxt: FontWeight.bold,),
              ]
              ),
              FormComponents(
                textInputType: TextInputType.emailAddress,
                controller: emailController,
              ),
              h(20),
              InkWell(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => VerifCode(),));
                  },
                  child: ButtonCompenent(textButton: "Send",buttonColor: mainColor,)),
              h(20),
              InkWell(
                  onTap: (){
                    Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => login(),));
                  },
                  child: TextComponents(txt: "Back to Login")
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:ecommerce/app/components/button_component.dart';
import 'package:ecommerce/app/components/form_components.dart';
import 'package:ecommerce/app/components/space.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';

class Inscription extends StatefulWidget {
  const Inscription({super.key});

  @override
  State<Inscription> createState() => _InscriptionState();
}

class _InscriptionState extends State<Inscription> {
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: TextComponents(txt: "Sign In Now",fwtxt: FontWeight.bold,sizetxt: 25,family: "Bold",)),
              h(40),
              TextComponents(txt: "Email/Phone",sizetxt: 17,),
              h(10),
              FormComponents(
                textInputType: TextInputType.emailAddress,
                controller: emailController,
              ),
              h(20),
              TextComponents(txt: "Phone Number",sizetxt: 17,),
              h(10),
              FormComponents(
                textInputType: TextInputType.phone,
                controller: phoneController,
              ),
              h(20),
              TextComponents(txt: "Password",sizetxt: 17,),
              h(10),
              FormComponents(
                hide: true,
                textInputType: TextInputType.visiblePassword,
                controller: passwordController,
              ),
              h(25),
              InkWell(
                  onTap: (){

                  },
                  child: ButtonCompenent(textButton: "Sign Up",buttonColor: mainColor,)),
              h(50),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: Container(
                      height: 1,
                      width: 120,
                      color: Colors.black38,
                    ),
                  ), w(20),
                  TextComponents(txt: "Or continue With",colortxt: Colors.black,),
                  w(20),
                  Expanded(
                    child: Container(
                      height: 1,
                      width: 120,
                      color: Colors.black38,
                    ),
                  ),
                ],
              ), h(20),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      child: Center(
                        child: TextComponents(txt: "Google"),
                      ),
                      height: 60,
                      decoration: BoxDecoration(
                        border: Border.all(color: mainColor),
                        borderRadius: BorderRadius.circular(10)
                      ),
                    ),
                  ),
                  w(20),
                  Expanded(
                    child: Container(
                      child: Center(
                        child: TextComponents(txt: "Facebook"),
                      ),
                      height: 60,
                      decoration: BoxDecoration(
                          border: Border.all(color: mainColor),
                          borderRadius: BorderRadius.circular(10)
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

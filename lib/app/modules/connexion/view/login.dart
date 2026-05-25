import 'package:ecommerce/app/components/button_component.dart';
import 'package:ecommerce/app/components/form_components.dart';
import 'package:ecommerce/app/components/space.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/app/modules/forgetpassword/view/forgotpassword.dart';
import 'package:ecommerce/app/modules/inscription/view/inscription.dart';
import 'package:ecommerce/app/modules/productpage/view/productpage.dart';
import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  TextEditingController emailController = TextEditingController();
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
              Center(child: TextComponents(txt: "Sign Up Now",fwtxt: FontWeight.bold,sizetxt: 25,family: "Bold",)),
              h(40),
              TextComponents(txt: "Email/Phone",sizetxt: 17,),
              h(10),
              FormComponents(
                textInputType: TextInputType.emailAddress,
                controller: emailController,
              ),
              h(20),
              TextComponents(txt: "Password",sizetxt: 17,),
              h(10),
              FormComponents(
                hide: true,
                textInputType: TextInputType.visiblePassword,
                controller: passwordController,
              ),
              h(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextComponents(txt: "Remember me",colortxt: Colors.black38,),
                 InkWell(
                     onTap: (){
                       Navigator.push(context,MaterialPageRoute(builder: (context)=> Forgotpassword(),));
                     },
                     child: TextComponents(txt: "Forget password?",colortxt: mainColor,fwtxt: FontWeight.bold,family: 'Bold',)),
                ],
              ),
              h(20),
              InkWell(
                  onTap: (){
                    print(emailController.text);
                    print(passwordController.text);
                    //Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>Productpage(),));
                  },
                  child: ButtonCompenent(textButton: "Login",buttonColor: mainColor,)),
              h(80),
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
              h(40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextComponents(txt: "Don't have any account ?",family: "Bold",),
                  InkWell(
                    onTap:(){
                      Navigator.push(context,MaterialPageRoute(builder: (context)=> Inscription(),));
                    },
                    child: TextComponents(txt: "Sign up",colortxt: mainColor,family: "Bold",)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

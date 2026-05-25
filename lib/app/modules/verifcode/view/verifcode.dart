import 'package:ecommerce/app/components/button_component.dart';
import 'package:ecommerce/app/components/space.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/app/modules/changepassword/view/changepassword.dart';
import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';

class VerifCode extends StatefulWidget {
  const VerifCode({super.key});

  @override
  State<VerifCode> createState() => _VerifCodeState();
}

class _VerifCodeState extends State<VerifCode> {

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
              TextComponents(txt: "Verification Code",sizetxt: 25,fwtxt: FontWeight.bold,family: "Bold",),
              h(15),
              TextComponents(txt: "Please enter the four digit code send to mmsoumah22@gmail.com",aligntxt: TextAlign.center,),
              h(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(4,(index) {
                  return Container(
                        height: 60,
                        width: 60,
                        child: TextField(
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            counterText: ''
                          ),
                          maxLength: 1,
                          onChanged: (value){
                            if(value.length==1 && index<5){
                              FocusScope.of(context).nextFocus();
                            }
                            else if(value.isEmpty && index>0){
                              FocusScope.of(context).previousFocus();
                            }
                          },
                        ),
                 );
                },),
              ),
              h(20),
              TextComponents(txt: "Code expire in : 02:30",sizetxt: 17,),
              h(20),
              InkWell(
                onTap: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)  => Changepassword(),));
                },
                child: Container(
                  margin: EdgeInsets.only(left: 20,right: 20),
                  child: 
                  ButtonCompenent(textButton: "Verify", buttonColor: mainColor,),
                ),
              ),
              h(20),
              TextComponents(txt: "Did not receive OTP? Resend",),
            ],
          ),
        ),
      ),
    );
  }
}


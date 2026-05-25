import 'package:flutter/material.dart';

import '../../../../utils/colors.dart';
import '../../../components/button_component.dart';
import '../../../components/space.dart';
import '../../../components/text_component.dart';
import '../../getstarted/view/getstarted.dart' show Getstarted;

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: TextComponents(txt: "Notification",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 20),
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          // padding: EdgeInsets.only(left: 20,right: 20),
          height: MediaQuery.of(context).size.height/1.5,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              //h(150),
              //Image.asset("assets/images/check.png",scale: 3.5,),
              Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  color: homeBg,
                  borderRadius: BorderRadius.circular(100)
                ),

                  child: Icon(Icons.notifications_off_outlined,color: mainColor,size: 130,)
              ),
              h(20),
              TextComponents(txt: "No Notification Here",sizetxt: 35,fwtxt: FontWeight.bold,family: "Bold",),
              h(15),
              TextComponents(txt: "There is no notification to\nshow right now",aligntxt: TextAlign.center,sizetxt: 20,),
              h(100),
              InkWell(
                  onTap: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Getstarted(),));
                  },
                  child: ButtonCompenent(textButton: "Go back to home",buttonColor: mainColor,))
            ],
          ),
        ),
      ),
    );
  }
}
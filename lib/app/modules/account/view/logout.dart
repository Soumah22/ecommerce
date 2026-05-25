import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';

import '../../../components/space.dart';
import '../../../components/text_component.dart';

class Logout extends StatelessWidget {
  const Logout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          padding: EdgeInsets.only(top: 25),
          height: 200,
          width: 380,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextComponents(txt: "Log Out",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 25),
              h(15),
              TextComponents(txt: "Are you sure you want to log out?",family: "Bold",sizetxt: 19,colortxt: Colors.black54),
              h(10),
              Divider(color: grisColor2,),
              Row(
                children: [
                  Container(
                    height: 70,
                    width: 190,
                    decoration: BoxDecoration(
                      //border: Border.all(color: grisColor2)
                    ),
                    child:Center(
                        child: TextComponents(txt: "Cancel",family: "Bold",sizetxt: 19,colortxt: Colors.black54),
                    ),
                  ),

                  Container(
                    height: 60,
                    width: 190,
                    decoration: BoxDecoration(
                        border: Border.symmetric(vertical: BorderSide(color: grisColor2))
                    ),
                    child:Center(
                      child: TextComponents(txt: "Yes, Log out",family: "Bold",sizetxt: 19,colortxt: Colors.redAccent),
                    ),
                  ),
                ],
              )


            ],
          ),
        ),
      ),
    );
  }
}

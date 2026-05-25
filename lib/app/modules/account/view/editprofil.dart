import 'package:ecommerce/app/components/button_component.dart';
import 'package:ecommerce/app/components/form_components.dart';
import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';

import '../../../components/space.dart';
import '../../../components/text_component.dart';

class Editprofil extends StatefulWidget {
  const Editprofil({super.key});

  @override
  State<Editprofil> createState() => _EditprofilState();
}

class _EditprofilState extends State<Editprofil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: TextComponents(txt: "Edit Profile",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 20),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            h(30),
            Center(
              child:
              Column(
                children: [
                  CircleAvatar(
                    radius: 70,
                    backgroundColor: homeBg,
                  ),
                  h(15),
                  TextComponents(txt: "Ripon Ahmed",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 20),
                ],
              ),
            ),
            h(40),
            TextComponents(txt: 'E-mail',family: 'Bold',fwtxt: FontWeight.bold,),
            h(13),
            FormComponents(hide: false,textInputType: TextInputType.emailAddress,),
            h(30),
            TextComponents(txt: 'Password',family: 'Bold',fwtxt: FontWeight.bold,),
            h(13),
            FormComponents(hide: true,textInputType: TextInputType.visiblePassword,),
            h(60),
            
            ButtonCompenent(textButton: 'Save',buttonColor: mainColor,)
          ],
        ),
      ),
    );
  }
}

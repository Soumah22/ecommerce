import 'package:flutter/material.dart';

import '../../../components/space.dart';
import '../../../components/text_component.dart';

class Privacypolicy extends StatelessWidget {
  const Privacypolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: TextComponents(txt: "Privacy Policy",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 20),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            h(10),
            TextComponents(txt: "Privacy Policy",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18,),
            h(20),
            TextComponents(txt: "At Man and Kids fashion house, we take your privacy seriously. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our mobile application Man and Kids fashion house.",),
            h(20),
            TextComponents(txt: 'Please read this Privacy Policy carefully. IF YOU DO NOT AGREE WITH THE TERMS OF THIS PRIVACY POLICY, PLEASE DO NOT ACCESS THE APPLICATION.'),
            h(30),
            TextComponents(txt: "Collection of Your Information",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18,),
            h(20),
            TextComponents(txt: 'We may collect information about you in a variety of ways. The information we may collect includes:'),
            h(20),
            TextComponents(txt: 'Information our servers automatically collect when you access the Application, such as your native actions that are intregal.'),
            h(30),
            TextComponents(txt: "Use of Your Information",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 18,),
            h(20),
            TextComponents(txt: 'We use the information we collect in order to:'),
            h(15),
            TextComponents(txt: '. Provide, operate, and maintain our Application;\n. Improve, personalize, and expand our Application;\n.Understand and analyze how you use our Application;\n.Develop new products, services, features, and functionality.')
          ],
        ),
      ),
    );
  }
}

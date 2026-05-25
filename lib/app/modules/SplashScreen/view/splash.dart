import 'package:ecommerce/app/components/space.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/app/modules/SplashScreen/controller/controller.dart';
import 'package:flutter/material.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    // TODO: implement initState
    time(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          height: 200,
          width: 200,
          child: Column(
            children: [
              Image.asset("assets/images/no-wifi.png",scale: 1.5,),
              h(20),
              TextComponents(txt: "ManMode",sizetxt: 30,fwtxt: FontWeight.bold,),
              TextComponents(txt: "Fashion Mouse",sizetxt: 20,),
            ],
          ),
          
        ),
      ),
    );
  }
}

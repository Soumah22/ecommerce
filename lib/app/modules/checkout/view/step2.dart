import 'package:ecommerce/app/modules/checkout/view/step3.dart';
import 'package:flutter/material.dart';

import '../../../../utils/colors.dart';
import '../../../components/button_component.dart';
import '../../../components/space.dart';
import '../../../components/text_component.dart';
import '../controller/controller.dart';

class Step2 extends StatefulWidget {
  const Step2({super.key});

  @override
  State<Step2> createState() => _Step2State();
}

class _Step2State extends State<Step2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: TextComponents(txt: "Checkout",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 20),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                w(100),
                TextComponents(txt: "Step:2",family: "Bold",),
              ],
            ),
            ProgressBar(stepActuel: 2,),
            h(20),
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextComponents(txt: "Select Payment Methods",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 22,),
              ],
            ),
            h(20),
            MethodePaiement(),

            h(60),
            InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) =>Step3(),));
                },
                child: ButtonCompenent(textButton: "Next",buttonColor: mainColor,)
            ),
          ],
        ),
      ),
    );
  }
}

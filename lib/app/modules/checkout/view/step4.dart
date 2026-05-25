import 'package:ecommerce/app/modules/checkout/view/payment.dart';
import 'package:ecommerce/app/modules/checkout/view/step3.dart';
import 'package:flutter/material.dart';

import '../../../../utils/colors.dart';
import '../../../components/button_component.dart';
import '../../../components/space.dart';
import '../../../components/text_component.dart';
import '../controller/controller.dart';

class Step4 extends StatefulWidget {
  const Step4({super.key});

  @override
  State<Step4> createState() => _Step4State();
}

class _Step4State extends State<Step4> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: TextComponents(txt: "Payment",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 20),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextComponents(txt: "Step:4",family: "Bold",),
              ],
            ),
            ProgressBar(stepActuel: 4,),
            h(20),
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextComponents(txt: "Nagad",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 22,),
              ],
            ),
            h(60),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextComponents(txt: "Main Amount",fwtxt: FontWeight.bold,),
                TextComponents(txt: "2400 Tk",fwtxt: FontWeight.bold,),
              ],
            ),
            h(13),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextComponents(txt: "Processing Fees",fwtxt: FontWeight.bold,),
                TextComponents(txt: "12 Tk",fwtxt: FontWeight.bold,),
              ],
            ),
            h(13),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextComponents(txt: "Total Amount",fwtxt: FontWeight.bold,),
                TextComponents(txt: "2412 Tk",fwtxt: FontWeight.bold,),
              ],
            ),
            h(20),
            Divider(color: grisColor2,),
            h(20),

            Center(
              child: TextComponents(txt: "Your Nagad Account Number",fwtxt: FontWeight.bold,sizetxt: 17,),
            ),

            h(15),
            TextFormField(
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "01200-000000",
              ),
              keyboardType: TextInputType.number,
            ),
            h(200),
            InkWell(
                onTap: (){
                 Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>Payment(),));
                },
                child: ButtonCompenent(textButton: "Next",buttonColor: mainColor,)
            ),
          ],
        ),
      ),
    );
  }
}

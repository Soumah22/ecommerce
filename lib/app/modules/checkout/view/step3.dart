import 'package:ecommerce/app/modules/checkout/view/step4.dart';
import 'package:flutter/material.dart';

import '../../../../utils/colors.dart';
import '../../../components/button_component.dart';
import '../../../components/space.dart';
import '../../../components/text_component.dart';
import '../controller/controller.dart';

class Step3 extends StatefulWidget {
  const Step3({super.key});

  @override
  State<Step3> createState() => _Step3State();
}

class _Step3State extends State<Step3> {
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
                w(200),
                TextComponents(txt: "Step:3",family: "Bold",),
              ],
            ),
            ProgressBar(stepActuel: 3,),
            h(20),
            TextComponents(txt: "Mobile Banking",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 22,),
            h(30),
            Container(
              height: 300,
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                ),
                itemCount: 6,
                itemBuilder: (context,index){
                  return Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                        color: homeBg,
                        borderRadius: BorderRadius.circular(10)
                    ),
                  );
                },
              ),
            ),


            h(150),
            InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) =>Step4(),));
                },
                child: ButtonCompenent(textButton: "Next",buttonColor: mainColor,)
            ),
          ],
        ),
      ),
    );
  }
}

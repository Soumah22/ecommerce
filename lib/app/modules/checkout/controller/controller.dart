import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';


//step 1

final List<String> Town =[
  "Cliquez ici pour choisir",
  "Rangpur",
  "Conakry",
];
String selectedValue="Cliquez ici pour choisir";

final List<String> District =[
  "Cliquez ici pour choisir",
  "Lansanayah",
  "Dixinn",
];
String selectedDistrict="Cliquez ici pour choisir";
class ProgressBar extends StatelessWidget {

  int stepActuel;

  ProgressBar({
    required this.stepActuel,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index){
        return Row(
          children: [
            Container(
              height: 28, width: 28,
              decoration: BoxDecoration(
                color: index<stepActuel? mainColor: homeBg,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            if(index<3)
              Container(
                height: 3, width: 75,
                decoration: BoxDecoration(
                  color: homeBg,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
          ],
        );
      }),
    );
  }
}

//step 2

class MethodePaiement extends StatefulWidget {
  const MethodePaiement({super.key});

  @override
  State<MethodePaiement> createState() => _MethodePaiementState();
}

class _MethodePaiementState extends State<MethodePaiement> {

  List<String> methodPaiement=[
    "Bank Transfers",
    "Mobile Banking",
    "Card",
    "Amazone Hub Counter",
    "Apple Pay",
    "Google Pay",
  ];
  String selectedPaie="";
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 427,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: grisColor2)
      ),
      child: ListView.builder(
          itemCount: methodPaiement.length,
          itemBuilder: (context, index){
        return Column(
          children: [
            ListTile(
              title: TextComponents(txt: methodPaiement[index],sizetxt: 16,family: 'Bold',),
              leading: Container(
                height: 40,width: 40,
                color: grisColor2,
              ),
              trailing: Radio(value: methodPaiement[index],groupValue: selectedPaie,onChanged: (value) {
                setState(() {
                  selectedPaie=value!;
                });
              },
              activeColor: mainColor,
              ),
              ),
            Divider(color: grisColor2,)
          ],
        );
      }),
    );
  }
}


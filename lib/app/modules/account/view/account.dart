import 'package:ecommerce/app/modules/account/view/editprofil.dart';
import 'package:ecommerce/app/modules/account/view/logout.dart';
import 'package:ecommerce/app/modules/account/view/notification.dart';
import 'package:ecommerce/app/modules/account/view/privacypolicy.dart';
import 'package:flutter/material.dart';

import '../../../../utils/colors.dart';
import '../../../components/space.dart';
import '../../../components/text_component.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: TextComponents(txt: "Account",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 20),
      ),
      body:
      ListView(
        padding: EdgeInsets.all(20),
        children: [
          h(15),
          InkWell(
            onTap: (){
              Navigator.push(context,MaterialPageRoute(builder: (context)=> Editprofil(),));
            },
            child: Container(
              decoration: BoxDecoration(
                color: grisColor2,
                borderRadius: BorderRadius.circular(5),
              ),
              child:
              ListTile(
                title: TextComponents(txt: "Edit Profile",sizetxt: 19,),
                leading: Icon(Icons.person_3_outlined,size: 28,),
              ),
            ),
          ),


           InkWell(
             onTap: (){
               Navigator.push(context, MaterialPageRoute(builder: (context) => Notifications(), ));
             },
             child: ListTile(
              title: TextComponents(txt: "Notification",sizetxt: 19,),
              leading: Icon(Icons.notifications_none,size: 28,),
                       ),
           ),
           ListTile(
            title: TextComponents(txt: "Order tracking Sources",sizetxt: 19,),
            leading: Icon(Icons.transgender_rounded,size: 28,),
          ),
           ListTile(
            title: TextComponents(txt: "Language",sizetxt: 19,),
            leading: Icon(Icons.translate,size: 28,),
          ),
           ListTile(
            title: TextComponents(txt: "Currency",sizetxt: 19,),
            leading: Icon(Icons.monetization_on,size: 28,),
            trailing: TextComponents(txt: 'BD Tk'),
          ),
           ListTile(
            title: TextComponents(txt: "Setting",sizetxt: 19,),
            leading: Icon(Icons.settings_suggest_outlined,size: 28,),
          ),
           ListTile(
            title: TextComponents(txt: "Help Center",sizetxt: 19,),
            leading: Icon(Icons.help_outline_rounded,size: 28,),
          ),
           InkWell(
             onTap: (){
               Navigator.push(context, MaterialPageRoute(builder: (context) => Privacypolicy(),));
             },
             child: ListTile(
              title: TextComponents(txt: "Privacy Policy",sizetxt: 19,),
              leading: Icon(Icons.privacy_tip_outlined,size: 28,),
                       ),
           ),
          InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Logout(),));
            },
            child: ListTile(
              title: TextComponents(txt: "Log Out",sizetxt: 19,),
              leading: Icon(Icons.logout_rounded,size: 28,),
            ),
          ),

        ],
      ),
    );
  }
}

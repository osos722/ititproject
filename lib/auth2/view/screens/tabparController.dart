import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../authFeature/view/screens/loginScreen.dart';
import '../../../authFeature/view/screens/signUpScreen.dart';

class Tabparcontroller1 extends StatelessWidget {
  const Tabparcontroller1({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
       child: Scaffold(
        appBar: AppBar(
          backgroundColor:const  Color(0xFFF5F5F3),
        bottom:const TabBar(
          labelColor: Colors.orange,
          unselectedLabelColor: Colors.grey,
          tabs: [
            Text(
              'Login',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold
              ),
            ),
            Text(
              'SignUp',
               style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold
              ),
            )
        ]
        )
       ),
       body:const TabBarView(children: [
        Loginscreen(),
        SignUpScreen()
       ]),
       )
       );
  }
}
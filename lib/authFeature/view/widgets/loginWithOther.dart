import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Loginwithother extends StatelessWidget {
  const Loginwithother({super.key,
  required this.textOfLogin,
    required this.icona,
  });
  final String textOfLogin;
  final IconData icona;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 45,
      decoration:BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: Colors.orange.withOpacity(0.5),
          width: 1
        )
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
          Icon(icona,),
           Text(
            textOfLogin,
            style:const TextStyle(color: Colors.black,fontWeight: FontWeight.bold),
          )
        ],),
      ),
    );
  }
}
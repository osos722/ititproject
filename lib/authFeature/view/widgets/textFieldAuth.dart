import 'package:flutter/material.dart';

class Textfieldauth extends StatelessWidget {
   const Textfieldauth({super.key,required this.controller1,required this.label,required this.icona,required this.ispassword,required this.toggleHidePassword,
   this.ispasswordVisible=true
});
 final  TextEditingController controller1;
 final String label;
 final IconData icona;
 final bool ispassword;
 final VoidCallback toggleHidePassword;
 final  bool ispasswordVisible;
  @override
  Widget build(BuildContext context) {
    return   TextField(
              controller: controller1,
              keyboardType: TextInputType.emailAddress,
               obscureText: ispassword ? !ispasswordVisible : false,
              decoration:InputDecoration(
                suffixIcon: ispassword
            ? IconButton(
                icon: Icon(
                  ispasswordVisible
                      ? Icons.visibility
                      : Icons.visibility_off,
                ),
                onPressed: toggleHidePassword,
              )
            : null,
                labelText: label,
                prefixIcon: Icon(icona),
                 border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),  
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20), 
          borderSide:const BorderSide(color: Colors.orange),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20), // 👈 عند التركيز
          borderSide:const  BorderSide(color: Colors.blue, width: 4),
        ),
              ),
  );
  }
}
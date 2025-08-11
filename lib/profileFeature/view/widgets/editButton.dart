import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Editbutton extends StatelessWidget {
  const Editbutton({super.key,
  required this.textofButton,
  required this.buttonFunc

  });
  final String textofButton;
  final VoidCallback buttonFunc;
  @override
  Widget build(BuildContext context) {
    return TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                 horizontal: 24,
                vertical: 12,
                      ),
                  ),
                     onPressed: buttonFunc,
                        child:  Text('$textofButton'),
                  );
  }
}
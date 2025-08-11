import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Detailscontainer extends StatelessWidget {
  const Detailscontainer({super.key,
  required this.deatailType,
  required this.icona,
  required this.containerText
  });
  final String deatailType;
  final IconData icona;
  final String containerText;
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.symmetric(horizontal:20),
      child: Center(
        child: Column(children: [
          Align(
            alignment:Alignment.topLeft,
            child: Text('$deatailType',
            style:const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold
            ),
            ),
          ),
        
        
        
          Container(
               width: double.infinity,
               height: 60,
               decoration:BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.orange.withOpacity(0.5),
                width: 1
              )
            ),
            child:  Row(
              mainAxisAlignment: MainAxisAlignment.start,
              //crossAxisAlignment: CrossAxisAlignment.start,
              children: [
               const SizedBox(width: 5,),
                Icon(icona,
                color: Colors.grey,
                size: 30,
                ),
                 Text('$containerText',
                style: TextStyle(
                  color: Colors.grey.withOpacity(0.9),
                  fontWeight: FontWeight.bold
                ),
                )
            ],
            ) ,
          ),
        ],
        ),
      ),
    );
  }
}
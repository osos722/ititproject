
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../screens/searshResult.dart';

class searchFieldInhomePage extends StatelessWidget {
   searchFieldInhomePage({
    super.key,
  });

  TextEditingController controller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  const EdgeInsets.symmetric(vertical: 10,horizontal: 15),
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow:const [
              BoxShadow(
                color: Colors.grey,
                spreadRadius: 2,
                blurRadius: 10,
                offset:Offset(0,3),
              )
            ]
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              const Icon(CupertinoIcons.search,
                color: Colors.red,
              ),
              Container(
                height: 50,
                width: 260,
                child: Padding(padding:const EdgeInsets.symmetric(horizontal: 15),
                  child: TextFormField(
                    onFieldSubmitted: (text){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Searshresult(foodNameinSearchResult: text,)));
                    },
                    decoration:const InputDecoration(
                      hintText: 'What would you like to have',
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
             const Icon(Icons.filter_list),

            ],
          ),
        ),
      ),
    );
  }
}

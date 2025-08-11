import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../screens/detailFoodScreen.dart';

class SinglePopularItem extends StatelessWidget {
  SinglePopularItem({
    super.key,required this.image,
    required this.foodName,
    required this.foodText,
    required this.foodNameRequest,
    required this.price
  });
  String image;
  String foodName;
  String foodText;
  String foodNameRequest;
  String price;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) =>  FoodDetailScreen(foodname3: foodNameRequest,),),);

      },
      child: Padding(padding: const EdgeInsets.symmetric(horizontal: 7),
        child: Container(
          width: 170,
          height: 225,
          decoration:BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 10,
                    offset:const Offset(0,3)
                )
              ]
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  child: Image.network('$image',
                    height: 125,
                  ),
                ),
                Text('$foodName',
                  style:const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4,),
                Text('$foodText',
                  style:const TextStyle(
                    fontSize: 15,
                    //fontWeight: FontWeight.bold,
                  ),
                ),
                const  SizedBox(height: 12,),
                 Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${price.toString()}',
                      style:const TextStyle(
                        color: Colors.red,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.favorite_border,
                      color: Colors.red,
                      size: 26,
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}


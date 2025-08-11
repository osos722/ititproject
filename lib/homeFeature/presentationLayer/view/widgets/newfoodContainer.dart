import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../screens/detailFoodScreen.dart';

class SingleCategoryItemWidget2 extends StatelessWidget {
  final String image;
  final String foodName;
  final String description;
  final double price;
  final String newFoodName;
  const SingleCategoryItemWidget2({
    super.key,
    required this.image,
    required this.foodName,
    required this.description,
    required this.price,
    required this.newFoodName
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) =>  FoodDetailScreen(foodname3: newFoodName,),),);      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Container(
          width: 380,
          height: 150,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                blurRadius: 10,
                spreadRadius: 3,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              InkWell(
                onTap: () {},
                child: Container(
                  alignment: Alignment.center,
                  height: 120,
                  width: 150,
                  child: Image.network(image),
                ),
              ),
              Container(
                width: 160,
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      '$foodName',
                      style:const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                    Text(
                      '$description',
                      style:const TextStyle(fontSize: 16),
                    ),

                    Text(
                      '\$${price}',
                      style:const TextStyle(
                        color: Colors.red,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  children: [
                    Icon(Icons.favorite_border, color: Colors.red, size: 26),
                    SizedBox(height: 68),
                    Icon(CupertinoIcons.cart, color: Colors.red, size: 26),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

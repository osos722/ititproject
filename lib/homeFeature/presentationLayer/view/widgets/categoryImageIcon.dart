import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FoodImageInFoddCategories extends StatelessWidget {
  FoodImageInFoddCategories({
    super.key,
    required this.image,
    required this.categoryName
  });
  String image;
  String categoryName;
  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.symmetric(horizontal: 10),
      child: InkWell(
        onTap: (){
          Navigator.pushNamed(context,'Categoryproductsscreen',
          arguments: categoryName,
          );
        },
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 2,
                  blurRadius: 10,
                  offset:Offset(0,3)
              )
            ],
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Image.asset(image,
            width: 50,
            height:50,
          ),
        ),
      ),
    );
  }
}

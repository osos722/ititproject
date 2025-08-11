import 'package:flutter/cupertino.dart';

import 'categoryImageIcon.dart';

class Categorieswidgets extends StatelessWidget {
  const Categorieswidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 15),
        child: Row(
            children:[
              FoodImageInFoddCategories(image: 'assetsImage/drink.png', categoryName: 'Cola',),
              FoodImageInFoddCategories(image: 'assetsImage/biryani.png', categoryName: 'sandwiches',),
              FoodImageInFoddCategories(image: 'assetsImage/pizza.png', categoryName: 'Pizza',),
              FoodImageInFoddCategories(image: 'assetsImage/burger.png', categoryName: 'Burger',),
            ]
        ),
      ),
    );
  }
}

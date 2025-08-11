import 'package:flutter/cupertino.dart';

import '../../../../categoryProductsFeatures/presentationLayer/view/widgets/foodContainer.dart';
import 'newfoodContainer.dart';

class Newfoodscrollview extends StatelessWidget {
  const Newfoodscrollview({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child:const Column(
        children: [
          SingleCategoryItemWidget2(
            image: 'https://cdn.pixabay.com/photo/2025/05/03/19/25/ai-generated-9576590_960_720.png',
            foodName: ' crispy Sandwich',
            description: 'see more',
            price: 165,
            newFoodName: 'Crispy-Shrimps-Sandwich',
          ),
          SingleCategoryItemWidget2(
            image: 'https://media.istockphoto.com/id/155388738/photo/grilled-shrimp-and-roasted-pepper-pizza.webp?a=1&b=1&s=612x612&w=0&k=20&c=aFAzCMbzDns6V20dteyU5esHJUGPqt-Y8hwAYroYU1w=',
            foodName: ' Pizza Seafood',
            description: 'see more',
            price: 130, newFoodName: 'Seafood-Pizza',
          ),
          SingleCategoryItemWidget2(
            image: 'https://media.istockphoto.com/id/1302436326/photo/junk-food-homemade-beef-burgers-on-vintage-wooden-background.webp?a=1&b=1&s=612x612&w=0&k=20&c=IiDpK6BfmaUSdlmc3r5-u-iLODon8L_rdVv5F6dslAE=',
            foodName: 'Wild salmon Burger',
            description: 'see more',
            price: 170,
            newFoodName: 'Wild-salmon-Burger',
          ),
        ],
      ),
    );
  }
}

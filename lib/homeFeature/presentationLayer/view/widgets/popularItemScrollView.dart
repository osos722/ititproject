import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ititproject/homeFeature/presentationLayer/view/widgets/popularItemWidget.dart';

class Popularitemscrollview extends StatelessWidget {
  const Popularitemscrollview({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: double.infinity,
        height: 228,
        child: ListView(
          scrollDirection: Axis.horizontal,
             children:[
               SinglePopularItem(
                image: 'https://media.istockphoto.com/id/2166728719/photo/delicious-cheeseburger-with-fresh-ingredients.webp?a=1&b=1&s=612x612&w=0&k=20&c=s8iNzsptTdkkk6Q0_XobG7i1VZZC3WkuX2zZY7Jxerc=',
                foodName: 'Cheese Burger',
                foodText: 'Taste our Burger',
                 foodNameRequest: 'Turkey-Burger',
                 price: "120",
              ),
               SinglePopularItem(
                 image: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8TWFyZ2hlcml0YSUyMHBpenphfGVufDB8fDB8fHww',
                 foodName: 'Margherita Pizza',
                 foodText: 'Taste our Pizza',
                 foodNameRequest: 'Margherita-Pizza',
                 price: '150',
               ),
               SinglePopularItem(
                 image: 'https://media.istockphoto.com/id/1206958466/photo/authentic-mexican-steak-torta.jpg?s=612x612&w=0&k=20&c=Ur_L4yjO7EzAU4t5l4pqCqr0Qjs8dZG1cdhj7PY4T9U=',
                 foodName: 'Kibda Sandwitch',
                 foodText: 'Taste our  Kibda',
                 foodNameRequest: 'Kebda-Sandwich',
                 price: '150',
               ),
             ]
        ),
    );
  }
}

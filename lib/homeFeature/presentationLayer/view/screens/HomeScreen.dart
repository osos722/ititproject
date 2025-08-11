import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../widgets/AppBar.dart';
import '../widgets/categoryHeadText.dart';
import '../widgets/categoryScrollWidget.dart';
import '../widgets/drawer.dart';
import '../widgets/newFoodScrollView.dart';
import '../widgets/popularItemScrollView.dart';
import '../widgets/searchField.dart';

class  Homescreen extends StatelessWidget {
  const  Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer:const  DrawerWidget(),
      body: ListView(
        children: [
         const AppBarWidget(),
            searchFieldInhomePage(),
            CategoryHeadText(headText: 'Categories',),
          const  Categorieswidgets(),
          CategoryHeadText(headText: 'Popular',),
          const Popularitemscrollview(),
          CategoryHeadText(headText: 'New',),
          const Newfoodscrollview(),
          FloatingActionButton(onPressed: (){

          },
          child: const Icon(Icons.shopping_cart),
          )
        ],
      ),
    );
  }
}

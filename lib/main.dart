
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';

import 'auth2/view/screens/tabparController.dart';
import 'categoryProductsFeatures/presentationLayer/manager/servicesLocator.dart';
import 'categoryProductsFeatures/presentationLayer/view/screens/categoryProductsScreen.dart';

void main() async {
  await Hive.initFlutter();
  final box=await Hive.openBox('tokenBox');
  print(box);
  setupServicesLocator();
  runApp(const MyApp());
}
late String catName;
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: '',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: const Color(0xFFF5F5F3),
        ),
        routes: {
          '/': (context) =>const  Tabparcontroller1(),
          'Categoryproductsscreen': (
              context) => const Categoryproductsscreen(),
          //  'catProducts':(context)=>const CartScreen(),
          //'itemPage':(context)=>const Itempage()
        }

    );
  }
}
import 'package:flutter/cupertino.dart';

class CategoryHeadText extends StatelessWidget {
  CategoryHeadText({
    super.key,
    required this.headText
  });
  final String headText;
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding:const EdgeInsets.only(top:20,left: 10),
      child: Text(
        '$headText',
        style:const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize:20,
        ),
      ),
    );
  }
}

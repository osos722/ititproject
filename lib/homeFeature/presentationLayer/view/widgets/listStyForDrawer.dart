import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LisTileForDrawer extends StatelessWidget {
  const LisTileForDrawer({
    super.key,
    required this.title,
    required this.icona,
    required this.navigationToScreen
  });
final String title;
final IconData icona;
final VoidCallback navigationToScreen;
  @override
  Widget build(BuildContext context) {
    return  ListTile(
      leading: Icon(
        icona,
        color: Colors.red,
      ),
      title: Text(
        '$title',
        style:const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      onTap:navigationToScreen ,

    );
  }
}

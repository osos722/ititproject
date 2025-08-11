import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../categoryNewScreen/categoryNewScreen.dart';
import '../homeFeature/presentationLayer/view/screens/HomeScreen.dart';
import '../profileFeature/view/screens/profileDetailsScreen.dart';

class BottomNavExample extends StatefulWidget {
  @override
  _BottomNavExampleState createState() => _BottomNavExampleState();
}

class _BottomNavExampleState extends State<BottomNavExample> {
  int _selectedIndex = 0;

  // الشاشات اللي هنبدل بينها
  final List<Widget> _pages = <Widget>[
    Homescreen(),
    Categorynewscreen(),
    Profiledetailsscreen()
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // تصميم الواجهة
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Category',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contacts),
            label: 'Contacts',
          ),
        ],
      ),
    );
  }
}
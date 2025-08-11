import 'package:flutter/material.dart';

import '../../../../profileFeature/view/screens/profileDetailsScreen.dart';
import 'listStyForDrawer.dart';


class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children:[
          const UserAccountsDrawerHeader(
                decoration: BoxDecoration(color: Colors.red),
                  accountName:  Text('Osama Emad',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold
                  ),
                  ) ,
                  accountEmail:  Text('osos@gmail.com',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: AssetImage('assetsImage/avatar.jpg'),
                ),
              ),


              LisTileForDrawer(
                title: 'Account',
               icona:Icons.person,
                navigationToScreen: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context){
                    return const Profiledetailsscreen();
                  }));
                },
               ),

          LisTileForDrawer(
            title: 'Home',
            icona: Icons.home, navigationToScreen: () {  },
          ),
          LisTileForDrawer(
            title: 'My Orders',
            icona: Icons.add_shopping_cart, navigationToScreen: () {  },
          ),
          LisTileForDrawer(
            title: 'My wish List',
            icona: Icons.favorite, navigationToScreen: () {  },
          ),
          LisTileForDrawer(
            title: 'Setting',
            icona: Icons.settings, navigationToScreen: () {  },
          ),
          LisTileForDrawer(
            title: 'LogOut',
            icona: Icons.exit_to_app, navigationToScreen: () {  },
          )
        ],
      ),
    );
  }
}



























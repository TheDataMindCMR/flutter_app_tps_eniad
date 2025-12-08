import 'package:flutter/material.dart';
import 'package:smartshop/pages/profil_page.dart';
import 'package:smartshop/pages/cart_page.dart';
import 'package:smartshop/pages/setting_page.dart';

class AppDrawer extends StatelessWidget{
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context){
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            child: Center(
              child: Text("SmartShop",style:TextStyle(fontSize: 22,fontWeight: FontWeight.bold)),
            ),
          ),
          ListTile(
            leading: Icon(Icons.shopping_bag),
            title:Text("Panier"),
            onTap: ()=>Navigator.push(
              context,
              MaterialPageRoute(builder: (_)=>const CartPage()),
            ),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title:Text("Profil"),
            onTap:()=>Navigator.push(
              context,
              MaterialPageRoute(builder: (_)=>const ProfilePage()),
            ),
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title:Text("Paramètres"),
            onTap:()=>Navigator.push(
              context,
              MaterialPageRoute(builder: (_)=>const SettingPage()),
            ),
          ),
        ],
      ),
    );
  }
}
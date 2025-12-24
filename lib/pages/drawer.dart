import 'package:flutter/material.dart';
import 'package:smartshop/pages/add_product_api_page.dart';
import 'package:smartshop/pages/api_products_page.dart';
import 'package:smartshop/pages/profil_page.dart';
import 'package:smartshop/pages/cart_page.dart';
import 'package:smartshop/pages/setting_page.dart';
import 'package:smartshop/pages/adit_product_api_page.dart';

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
          ListTile(
            leading: Icon(Icons.cloud_download),
            title: Text("API GET(récupérer des données)"),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>const ApiProductsPage() ,
              )
            ),
          ),
          ListTile(
            leading: Icon(Icons.cloud_upload),
            title: Text("API POST(envoyer des données)"),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>const AddProductApiPage() ,
              )
            ),
          ),
          ListTile(
            leading: Icon(Icons.edit),
            title: Text("API PUT(Modification)"),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>const EditProductApiPage() ,
              )
            ),
          )
        ],
      ),
    );
  }
}
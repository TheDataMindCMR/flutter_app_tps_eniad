import 'package:flutter/material.dart';
import 'package:smartshop/pages/home_page.dart';
import 'package:smartshop/pages/profil_page.dart';
import 'package:smartshop/pages/cart_page.dart';
import 'package:smartshop/pages/drawer.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen>createState()=> _MainScreenState();
}

class _MainScreenState extends State<MainScreen>{
  int index=0;

  final List<Widget> pages = const[
    HomePage(),
    CartPage(),
    ProfilePage()
  ];

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(
        title: Text("SmartShop",style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),)
        ,backgroundColor: Colors.teal,),
      drawer:AppDrawer(),
      body:pages[index],

      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_)=>const CartPage()),
          );
        },
        child: Icon(Icons.shopping_cart),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i)=>setState(() => index=i),
        items: const[
          BottomNavigationBarItem(icon: Icon(Icons.home),label:"Accueil"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag),label:"Panier"),
          BottomNavigationBarItem(icon: Icon(Icons.person),label:"Profil"),
        ],
      ),
    );
  }
}
//================= Home Page =================//
import 'package:flutter/material.dart';
import 'profil_page.dart';
import '../widgets/product_card.dart';
class HomePage extends StatelessWidget{
  const HomePage({super.key});
  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text(
          'SmartShop',
          style: TextStyle(
            fontSize: 24,
            color: Colors.black,
          ),
        ),
        actions: [
  ElevatedButton.icon(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProfilPage(
        )),
        
      );
    },
    icon: const Icon(Icons.person,
    size: 28,
    color: Colors.black54,
    ),
    label: const Text('',style: TextStyle(color: Colors.teal),),
    style:ElevatedButton.styleFrom(
      backgroundColor: Colors.teal,
      elevation: 0,
      
    ),
  ),
  const SizedBox(width: 0),
  const Icon(Icons.shopping_cart),
  const SizedBox(width: 10),
],

      ),
      body: Padding(padding: const EdgeInsets.all(10.0),
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        children: const[
          ProductCard(
           imagePath:'assets/images/phone.png',
           name: 'Smartphone', 
           price: 2999,
           description: 'Un smartphone haut de gamme avec un écran OLED et une caméra de 48MP.',
           ),
           
          ProductCard(
            imagePath: 'assets/images/laptop.png',
            name: 'Ordinateur Portable', 
            price: 8999,
            description: 'Un ordinateur portable puissant avec un processeur Intel i7 et 16 Go de RAM.',
            ),
          ProductCard(
            imagePath: 'assets/images/watch.png', 
            name: 'Smartwatch', 
            price: 999,
            description: 'Une smartwatch élégante avec suivi de la condition physique et notifications intelligentes.',
            )
        ],
      ),
      )
      
    );
  }
}
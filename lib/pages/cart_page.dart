import 'package:flutter/material.dart';
import 'package:smartshop/pages/cart.dart';

class CartPage extends StatelessWidget{
  const CartPage({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("Mon Panier"),backgroundColor: Colors.teal,),
      body:Center(
        child:Text("Article dans le panier:${Cart.count}",style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold)),
      ),
    );
  }
}
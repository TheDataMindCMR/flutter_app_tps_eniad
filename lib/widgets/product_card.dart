
import 'package:flutter/material.dart';
import 'package:smartshop/pages/product_page.dart';
//================= Product Card =================//
class ProductCard extends StatelessWidget{
  final String imagePath;
  final String name;
  final double price;
  final String description;
  //Constructeur qui reçoit les valeurs quand on crée une carte
  const ProductCard({
    
    required this.imagePath,
    required this.name,
    required this.price,
    required this.description,

    super.key,
  });
  @override
  Widget build (BuildContext context){
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      elevation: 4,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(child:   Image.asset(imagePath)),
          const SizedBox(height: 8),
          Text(name,style: TextStyle(fontWeight: FontWeight.bold),),
          Text(
            '$price DH',
            style: TextStyle(color: Colors.teal),
          ),
          const SizedBox(height: 6),
          ElevatedButton.icon(onPressed: (){
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductPage(
                  imagePath: imagePath,
                  name: name,
                  price: price,
                  description: description,
                ),
              ),
            );
          },
          icon: const Icon(Icons.info_outline,color: Colors.white,),
          label: const Text('Détails',style: TextStyle(color: Colors.white),),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          
          )
          )
        ],
      ),
    );
 }
}



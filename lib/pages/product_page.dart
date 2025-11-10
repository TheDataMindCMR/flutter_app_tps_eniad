import 'package:flutter/material.dart';
//================= Product Page =================//

class ProductPage extends StatelessWidget{
  final String imagePath;
  final String name;
  final double price;
  final String description;
  
  
  
  const ProductPage({
    required this.imagePath,
    required this.name,
    required this.price,
    required this.description,
    super.key,
  });
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.teal,
      ),
      body: 
      Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(child: Image.asset(imagePath, height: 250,)),
                  const SizedBox(height:20),
                  Text(
                    name,
                    style: TextStyle(
                      fontSize:22,
                      fontWeight:FontWeight.bold,
                    ),
                    textAlign: TextAlign.start,
                  ),
                  const SizedBox(height: 10,),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize:16,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.start,
                  ),
                  const SizedBox(height: 15,),
                  Row(
                    children: const[
                      Icon(Icons.star, color: Colors.amber,),
                      Icon(Icons.star, color: Colors.amber,),
                      Icon(Icons.star, color: Colors.amber,),
                      Icon(Icons.star_half, color: Colors.amber,),
                      Icon(Icons.star_border, color: Colors.black45,),
                    ],
                  ),
                  const SizedBox(height: 15,),
                  Text(
                    'Prix:$price DH',
                    style:const TextStyle(
                      fontSize:16,
                      color: Colors.teal,
                      fontWeight: FontWeight.bold,
                      
                    ),
                    textAlign: TextAlign.start,
                  ),
                ],
              ),
            ),
            
            ElevatedButton.icon(
              onPressed:(){
                
              },
              icon:const Icon(Icons.add_shopping_cart),
              label: const Text('Ajouter au panier'),
              style:ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              )
            )
          ],
        ),
        )
    );
  }
}
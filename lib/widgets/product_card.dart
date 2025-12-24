
/*import 'package:flutter/material.dart';
import 'package:smartshop/pages/product_page.dart';
class ProductCard extends StatelessWidget{
  final String imagePath;
  final String name;
  final String price;
  final String description;
  final VoidCallback onDetails;
  //Constructeur qui reçoit les valeurs quand on crée une carte
  const ProductCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.price,
    required this.description,
    required this.onDetails,
  });

  @override
  Widget build (BuildContext context){
    return GestureDetector(
      onTap:(){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductPage(imagePath: imagePath, name: name, price: price, description: description)));
      },
      child:Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Expanded(
              child:Image.asset(imagePath,fit:BoxFit.contain),
            ),
            SizedBox(height: 10),
            Text(name,style:TextStyle(fontWeight: FontWeight.bold)),
            Text(price, style: TextStyle(color: Colors.teal)),
            SizedBox(height: 10),

            ElevatedButton.icon(style: ElevatedButton.styleFrom(backgroundColor: Colors.teal), onPressed: onDetails,icon: Icon(Icons.error_outline), label: Text("Détails"),)
          ],
        ),
      ),
    ),
    );
    
 }
}*/



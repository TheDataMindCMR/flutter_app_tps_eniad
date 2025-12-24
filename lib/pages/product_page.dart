/*import 'package:flutter/material.dart';
import 'package:smartshop/pages/cart.dart';

class ProductPage extends StatefulWidget{
  final String imagePath;
  final String name;
  final String price;
  final String description;

  const ProductPage({
    super.key,
    required this.imagePath,
    required this.name,
    required this.price,
    required this.description,
  });
  @override
  State<ProductPage>createState()=>_ProductPageState();
}
class _ProductPageState extends State<ProductPage>{
  bool added=false;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("Détails du Produit"),backgroundColor:Colors.teal ,),

      body: Padding(
        padding: EdgeInsets.all(16),
        child:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child:Image.asset(widget.imagePath,height: 220),),
            SizedBox(height: 20),
            Text(widget.name,style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),),
            SizedBox(height: 10),
            Text(widget.description),
            SizedBox(height:10 ,),
            Row(
              children: [
                Icon(Icons.star,color: Colors.amber,),
                Icon(Icons.star,color: Colors.amber,),
                Icon(Icons.star,color: Colors.amber,),
                Icon(Icons.star_half,color: Colors.amber,),
                Icon(Icons.star_border,color:Colors.black45)
              ],
            ),
            SizedBox(height: 10),
            Text("Prix:${widget.price}",style: TextStyle(color: Colors.teal,fontSize: 18,fontWeight: FontWeight.bold)),
            Spacer(),
            Center(
              child:ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              onPressed: () {
                setState(() {
                  added=!added;
                });
                Cart.add();
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Ajouté au panier")),
                );
              },
              icon: Icon(Icons.add_shopping_cart),
              label: Text(added?"Ajouté":"Ajouter au Panier"),
            ),
            ),
            
          ],
        ),
      ),
    );
  }
}*/
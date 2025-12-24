import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AddProductApiPage extends StatefulWidget{
  const AddProductApiPage({super.key});
  @override
  State<AddProductApiPage> createState()=>_AddProductApiPageState();
}
class _AddProductApiPageState extends State<AddProductApiPage>{
  final TextEditingController nameController=TextEditingController();
  final TextEditingController priceController=TextEditingController();
  final TextEditingController descriptionController=TextEditingController();

  bool loading=false;
  //Envoi Post
  Future<void> envoyerProduct() async{
    setState(() {
      loading=true;
    });
    final response=await http.post(
      Uri.parse("https://jsonplaceholder.typicode.com/posts"),
      headers: {"Content-Type":"application/json"},
      body: jsonEncode(
        {
          "title":nameController.text,
          "body":descriptionController.text,
          "price":priceController.text,
          "userId":1,
        }
      )
    );
    setState(() {
      loading=false;
    });
    
    if(response.statusCode==201){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, color: Colors.green),
              SizedBox(width: 8),
              Text(
                "Produit envoyé avec succès !",
                style: TextStyle(color: Colors.green),
              ),
            ],
         ) ),
      );
      //vider les champs
      nameController.clear();
      priceController.clear();
      descriptionController.clear();
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur serveur:${response.statusCode}"))
      );
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(
        title: const Text("Ajouter produit API"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText:"Nom du produit", 
              ),
            ),
            const SizedBox(height: 10,),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Prix",
              ),
            ),
            const SizedBox(height: 10,),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(
                labelText: "Description",
              ),
            ),
            const SizedBox(height: 20,),
            ElevatedButton(
              onPressed: loading?null:envoyerProduct,
              child: loading?const CircularProgressIndicator(color: Colors.white,):const Text("Envoyer au serveur")
            ),
          ],
        ),
      ),
    );
  }
  
}
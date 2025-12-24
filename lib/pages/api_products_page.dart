import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:io';



class ApiProductsPage extends StatefulWidget {
  const ApiProductsPage({super.key});

  @override
  State<ApiProductsPage> createState() => _ApiProductsPageState();
}

class _ApiProductsPageState extends State<ApiProductsPage> {
  List products = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    apiProduct();
  }

  // Appel API GET
  Future<void> apiProduct() async {
    final url=Uri.parse("https://jsonplaceholder.typicode.com/users");
    try {
      final response=await http.get(url).timeout(const Duration(seconds:5));
      //Cas Normal
      if(response.statusCode==200){
        setState(() {
          products=jsonDecode(response.body);
          loading=false;
        });
      }
      //Cas 2:Erreur serveur 500
      else if(response.statusCode>=500 || response.statusCode>=400){
        setState(() {
          loading=false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Erreur serveur-Réessayez plus tard")),
        );
      }
      //autres erreurs
      else{
        setState(() {
          loading=false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Erreur :${response.statusCode}")),
        );
      }
    } 
     //Cas 1: Pas d'internet
      on SocketException{
        setState(() {
          loading=false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Erreur réseau – Vérifiez votre connexion"))
        );
      }
      //Cas 3: Timeout
      on TimeoutException{
        setState(() {
          loading=false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Temps de réponse est dépassé"))
        );
      }
    catch (e) {
      setState(() {
        loading=false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur inconnue: $e"))
      );
    }
  }

  // Supprimer un produit
  Future<void> deleteProduct(int id) async {
    final response = await http.delete(
      Uri.parse("https://jsonplaceholder.typicode.com/users/$id"),
    );
    if (response.statusCode == 200 || response.statusCode == 204) {
      setState(() {
        products.removeWhere((product) => product['id'] == id);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Supprimé sur le serveur"))
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur lors de la suppression")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Produits depuis API"),
        backgroundColor: Colors.teal,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final user = products[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(user["name"]),
                    subtitle: Text(user["email"]),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => deleteProduct(user['id']),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

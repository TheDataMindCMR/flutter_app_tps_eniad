import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class EditProductApiPage extends StatefulWidget {
  const EditProductApiPage({super.key});

  @override
  State<EditProductApiPage> createState() => _EditProductApiPageState();
}

class _EditProductApiPageState extends State<EditProductApiPage> {
  final TextEditingController nameController = TextEditingController();
  bool loading = false;
  String? serverResponse;

  // PUT API
  Future<void> updateProduct() async {
    setState(() {
      loading = true;
    });

    final response = await http.put(
      Uri.parse("https://jsonplaceholder.typicode.com/posts/1"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "title": nameController.text,
      }),
    );

    setState(() {
      loading = false;
      serverResponse = response.body;
    });

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.edit, color: Colors.green),
              SizedBox(width: 8),
              Text(
                "Produit modifié avec succès !",
                style: TextStyle(color: Colors.green),
              ),
            ],
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Erreur serveur : ${response.statusCode}"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Modifier Produit API"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Nouveau nom du produit",
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: loading ? null : updateProduct,
              child: loading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("Modifier sur le serveur"),
            ),

            const SizedBox(height: 20),

            if (serverResponse != null)
              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    "Réponse serveur :\n$serverResponse",
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

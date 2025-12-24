import 'package:flutter/material.dart';
import '../widgets/product_title.dart';
import 'package:smartshop/pages/history_page.dart';


// Classe modèle pour simuler tes produits
class Products {
  final String name;
  final String price;
  final String imagePath;

  Products({required this.name, required this.price, required this.imagePath});
}

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
 
  
  List<Products> allProducts = [
    Products(name: 'Smartphone Pro', price: '2999.0 DH', imagePath: 'assets/images/phone.png'),
    Products(name: 'Ordinateur Portable', price: '8999 DH', imagePath: 'assets/images/laptop.png'),
    Products(name: 'Smartwatch', price: '999 DH', imagePath: 'assets/images/watch.png'),
  ];

  List<Products> filteredList = [];

  @override
  void initState() {
    super.initState();
    filteredList = allProducts; 
    Log.addAction("Ouverture de page de recherche");
  }
  
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recherche'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher un produit...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.search),
              ),
              onChanged: (value) {
                setState(() {
                  filteredList = allProducts
                      .where((p) => p.name.toLowerCase().contains(value.toLowerCase()))
                      .toList();
                });
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredList.length,
              itemBuilder: (context, index) {
                final product = filteredList[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: ProductTitle(
                    name: product.name,
                    price: product.price,
                    imagePath: product.imagePath,
                    isFavorite: false,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

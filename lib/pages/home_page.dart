import 'package:flutter/material.dart';
import 'package:smartshop/pages/search_page.dart';
import 'package:smartshop/pages/history_page.dart';
import 'package:smartshop/pages/favorites_page.dart';
import 'package:smartshop/services/db_services.dart';
import 'package:smartshop/services/json_service.dart';
import 'package:smartshop/widgets/product_title.dart';
import 'package:smartshop/widgets/section_title.dart';
import 'package:smartshop/models/product.dart';
import 'package:smartshop/pages/cart.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool added=false;
  final DbServices db = DbServices();
  final JsonService jsonService = JsonService();
  List<Map<String, dynamic>> favorite = [];

  @override
  void initState() {
    super.initState();
    loadFavoris();
  }

  Future<void> loadFavoris() async {
    final data = await db.getProduitsFavorit();
    setState(() => favorite = data);
  }

  bool isFavorite(String name) {
    return favorite.any((prod) => prod['name'] == name);
  }

  final List<String> categories = ["Phones", "Laptops", "Watch", "Gaming"];
  int selectIndex = 0;

  void showProductBottomSheet(Product product) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Image.asset(product.imagePath, height: 150),
            const SizedBox(height: 10),
            Text(product.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text(product.price, style: const TextStyle(fontSize: 16, color: Colors.teal)),
            const SizedBox(height: 5),
            Text(product.desc, style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 20),
            added? 
            ElevatedButton(
              onPressed: () {
                setState(() {
                  added=!added;
                });
                Cart.add();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Ajouté au panier")),
                );
              },
              child: Text("Ajouter au panier"),
            )
            :ElevatedButton(
              onPressed: (){
                setState(() {
                  added==added;
                });
                Cart.remove();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Rétirer au panier")),
                );
              },
              child:Text("Rétirer")
            )
          ]),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const SectionTitle(title: "Catégories"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FavoritesPage()),
            ).then((_) => loadFavoris()),
          ),
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryPage())),
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchPage())),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 10),
            child: Row(
              children: List.generate(categories.length, (index) {
                bool selected = selectIndex == index;
                return GestureDetector(
                  onTap: () => setState(() => selectIndex = index),
                  child: Container(
                    margin: const EdgeInsets.only(right: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      color: selected ? Colors.teal : Colors.blue,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      categories[index],
                      style: TextStyle(
                        fontSize: 15,
                        color: selected ? Colors.white : Colors.white70,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const SectionTitle(title: "Produits"),
            const SizedBox(height: 20),
            Expanded(
              child: FutureBuilder<List<Product>>(
                future: jsonService.loadProducts(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text("Erreur: ${snapshot.error}"));
                  }
                  final products = snapshot.data!;
                  return ListView.separated(
                    itemCount: products.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 2),
                    itemBuilder: (_, index) {
                      final product = products[index];
                      return ProductTitle(
                        name: product.name,
                        price: product.price,
                        imagePath: product.imagePath,
                        isFavorite: isFavorite(product.name),
                        onTap: () => showProductBottomSheet(product),
                        onFavoriteTap: () async {
                          if (isFavorite(product.name)) {
                            final fav = favorite.firstWhere((p) => p['name'] == product.name);
                            await db.deleteProduitFavorit(fav['id']);
                          } else {
                            await db.insertProduitFavorit(
                              product.name,
                              double.parse(product.price.replaceAll(' DH', '')),
                              product.imagePath,
                            );
                          }
                          loadFavoris();
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

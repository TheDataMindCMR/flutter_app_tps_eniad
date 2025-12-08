//================= Home Page =================//
import 'package:flutter/material.dart';
import 'package:smartshop/pages/product_page.dart';
import 'package:smartshop/pages/search_page.dart';
import 'package:smartshop/widgets/product_title.dart';
import 'package:smartshop/widgets/section_title.dart';
import'package:smartshop/pages/history_page.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    Log.addAction("Ouverture page Home");
  }
  final List<String> categories = [
    "Phones",
    "Laptops",
    "Watch",
    "Gaming",
    "Accessoires"
  ];

  int selectIndex = 0;

  // ---------------- BottomSheet ----------------
  void showProductBottomSheet(String name, String price, String imagePath) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(imagePath, height: 150),
              const SizedBox(height: 10),
              Text(
                name,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              Text(
                price,
                style: const TextStyle(fontSize: 16, color: Colors.teal),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // fermer le BottomSheet
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductTitle(
                        name: name,
                        price: price,
                        imagePath: imagePath,
                      ),
                    ),
                  );
                },
                child: const Text("Voir détails"),
              ),
            ],
          ),
        );
      },
    );
  }

  // ---------------- Build ----------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const SectionTitle(title: "Catégories"),
        actions: [
          IconButton(
            icon:const Icon(Icons.bar_chart),
            onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const HistoryPage(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SearchPage(),
                ),
              );
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  categories.length,
                  (index) {
                    bool isSelected = selectIndex == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectIndex = index;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 4),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.teal : Colors.blue,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          categories[index],
                          style: TextStyle(
                            fontSize: 15,
                            color:
                                isSelected ? Colors.white : Colors.white70,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView(
          padding: const EdgeInsets.only(left: 6.0, top: 0.0),
          children: [
            const SizedBox(height: 10),
            const SectionTitle(title: "Produits"),
            const SizedBox(height: 20),
            ProductTitle(
              name: 'Smartphone Pro',
              price: "2999.0 DH",
              imagePath: 'assets/images/phone.png',
              onTap: () {
                showProductBottomSheet(
                    'Smartphone Pro', "2999.0 DH", 'assets/images/phone.png');
              },
            ),
            const SizedBox(height: 20),
            ProductTitle(
              name: 'Ordinateur Portable',
              price: "8999 DH",
              imagePath: 'assets/images/laptop.png',
              onTap: () {
                showProductBottomSheet('Ordinateur Portable', "8999 DH",
                    'assets/images/laptop.png');
              },
            ),
            const SizedBox(height: 20),
            ProductTitle(
              name: 'Smartwatch',
              price: '999 DH',
              imagePath: 'assets/images/watch.png',
              onTap: () {
                showProductBottomSheet(
                    'Smartwatch', '999 DH', 'assets/images/watch.png');
              },
            ),
          ],
        ),
      ),
    );
  }
}

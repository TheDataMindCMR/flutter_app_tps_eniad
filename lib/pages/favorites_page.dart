import 'package:flutter/material.dart';
import 'package:smartshop/services/db_services.dart';
import 'package:smartshop/pages/history_page.dart';
class FavoritesPage extends StatefulWidget{
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}
class _FavoritesPageState extends State<FavoritesPage>{
  final DbServices db = DbServices();
  List<Map<String, dynamic>> favorite = [];
  @override
  void initState(){
    super.initState();
    loadFavoris();
    Log.addAction("Ouverture page favoris");
  }
  Future<void> loadFavoris() async{
    final data = await db.getProduitsFavorit();
    setState((){
      favorite = data;
    });
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("Favoris", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child:favorite.isEmpty?
        Center(
          child: Text("Aucun produit favori ajouté.", style: TextStyle(fontSize: 18),),
        ):
        ListView.builder(
          itemCount: favorite.length,
          itemBuilder: (context,index){
            final prod = favorite[index];
            return Card(
              child: ListTile(
                leading: Image.asset(prod['imagePath'], width: 50, height: 50,),
                title: Text(prod['name'],),
                subtitle: Text("${prod['price']} DH", style: TextStyle(color: Colors.teal),),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red,),
                  onPressed: () async{
                    await db.deleteProduitFavorit(prod['id']);
                    loadFavoris();
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
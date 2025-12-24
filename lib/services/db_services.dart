import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
class DbServices {
  static Database? _db;
  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }
  //initialisation de la base de données
  Future<Database> initDB() async{
    String path=join(await getDatabasesPath(),'produitfavorit.db');
    return await openDatabase(path,version: 1,
      onCreate: (Database db,int version) async{
        await db.execute('''
          CREATE TABLE produitfavorit(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT not null,
            price double not null,
            imagePath TEXT not null
          )
        ''');
      }
    );
  }
  //insérer un produit favori
  Future<void>insertProduitFavorit(String name, double price, String imagePath) async{
    final db=await database;
    await db.transaction((txn) async{
      await txn.insert('produitfavorit', {
        'name':name,
        'price':price,
        'imagePath':imagePath
      });
    });
  }
  //Lire les produits favoris
  Future<List<Map<String,dynamic>>> getProduitsFavorit() async{
    final db=await database;
    return await db.query('produitfavorit');
  }
  //supprimer un produit favori
  Future<void> deleteProduitFavorit(int id) async{
    final db=await database;
    await db.transaction((txn)async{
      await txn.delete('produitfavorit',where: 'id=?',whereArgs: [id]);
    });
  }
}
import 'package:flutter/material.dart';
import 'package:smartshop/pages/history_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
class PrefsPage extends StatefulWidget{
  const PrefsPage({super.key});
  @override
  State<PrefsPage> createState() => _PrefsPageState();
}
class _PrefsPageState extends State<PrefsPage>{
  final TextEditingController _usernameController=TextEditingController();
  bool isDarkMode=false;
  int cartCount=0;
  @override
  void initState(){
    super.initState();
    loadProfs();
    Log.addAction("Ouverture page Préférences");
  }
  //Charger les préférences
  Future <void>loadProfs()async{
    final prefs=await SharedPreferences.getInstance();
    setState(() {
      _usernameController.text=prefs.getString('username')??'';
      isDarkMode=prefs.getBool('darkMode')??false;
      cartCount=prefs.getInt('cartCount')??0;
    });
  }
  //Sauvegarder les préférences
  Future<void>savePrefs()async{
    final prefs=await SharedPreferences.getInstance();
    await prefs.setString('username', _usernameController.text);
    await prefs.setBool('darkMode', isDarkMode);
    await prefs.setInt('cartCount', cartCount);
  }
  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar:AppBar(
        title: const Text("Préférences",style: TextStyle(fontSize: 24.0,fontWeight: FontWeight.bold),),
        backgroundColor: Colors.teal,
      ),
      body:Padding(padding: const EdgeInsets.all(16.0),
      child: ListView(
        children: [
          //Nom d'utilisateur
          TextField(
            controller: _usernameController,
            decoration: const InputDecoration(
              hintText: "Nom d'utilisateur",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          //Mode sombre(visuel)
          ListTile(
            leading: const Icon(Icons.dark_mode),
            title: const Text("Mode Sombre"),
            subtitle: Text(isDarkMode ? "Activé":"Désactivé"),
            trailing: Switch(value: isDarkMode, onChanged: (value){
              setState(() {
                isDarkMode=value;
              });
            }),
          ),
          const SizedBox(height: 20),
          //Nombre d'articles dans le panier
        ],
      ),
      ),
    );
  }
}
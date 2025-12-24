import 'package:flutter/material.dart';
import 'package:smartshop/pages/history_page.dart';
import 'package:smartshop/pages/prefs_page.dart';

class SettingPage  extends StatefulWidget{
  const SettingPage ({super.key});
  @override
  State<SettingPage > createState() => _SettingPageState ();
}
class _SettingPageState extends State<SettingPage>{
  bool darkMode = false;
  double sliderValue=0.0;
  @override
  void initState(){
    super.initState();
    Log.addAction("Ouverture page Setting");
  }
  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar:AppBar(
        title:const Text("Paramètres",style: TextStyle(fontSize: 24.0,fontWeight: FontWeight.bold),),
        backgroundColor: Colors.teal,
      ),
      body:Padding(padding: const EdgeInsets.all(8.0),
      child: ListView(
        children: [
          //Mode sombre
          ListTile(
            leading: const Icon(Icons.dark_mode),
            title: const Text("Mode Sombre"),
            subtitle: Text(darkMode ? "Activé":"Désactivé"),
            trailing: Switch(value: darkMode, onChanged: (value){
              setState(() {
                darkMode=value;
              });
            }),
          ),
          const Divider(),
          //Slider préference
          ListTile(
            leading: const Icon(Icons.volume_up),
            title: const Text("Volume"),
            subtitle: Text("Niveau: ${sliderValue.round()}"),
          ),
          Slider(
            value: sliderValue,
            min: 0,
            max: 100,
            divisions: 10,
            label: sliderValue.round().toString(),
            onChanged: (value){
              setState(() {
                sliderValue=value;
              });
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Préférences"),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PrefsPage()),
              );
            },
          ),
          
          const Divider(),
          //Autres options visuels
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text("À propos"),
            subtitle: const Text("Version 1.0.0"),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("Déconnexion"),
            onTap: () {
              
            },
          ),

          SizedBox(height: 30,),
          /*ElevatedButton(
            onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PrefsPage(),
                ),
              );
            },
           child: Text("Aller aux Préférences")),
           */
        ],
      )),
    );
  }

}
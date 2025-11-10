
import 'package:flutter/material.dart';
class ProfilPage extends StatelessWidget{
  const ProfilPage({super.key});
  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Profil'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child:Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/images/logo.png'),

            ),
            const SizedBox(height: 15,),
            const Text('Camara Nouha',
            style:TextStyle(
              fontSize: 22, fontWeight: FontWeight.bold
            )
            ),
            const Text('Filière : Intelligence Artificielle'),
            const Text('École : ENIAD Berkane'),
            const Divider(height: 30, thickness: 1),
            const ListTile(
              leading: Icon(Icons.email, color: Colors.black45),
              title: Text('n.camara@ump.ac.ma'),
            ),
            const ListTile(
              leading: Icon(Icons.phone, color: Colors.black45),
              title: Text('+212 6 77 77 77 77'),
            ),
            const ListTile(
              leading: Icon(Icons.location_pin, color: Colors.black45),
              title: Text('Berkane, Maroc'),
            ),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.edit),
              label: const Text('Modifier mes informations'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
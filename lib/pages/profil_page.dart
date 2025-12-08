
import 'package:flutter/material.dart';
class ProfilePage extends StatelessWidget{
  const ProfilePage({super.key});

  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Mon Profil'),backgroundColor: Colors.teal,),

      body: Column(
        children: [
          SizedBox(height: 20),
          CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage("assets/images/logo.png"),
          ),
          SizedBox(height: 15),
          Text("Nouha Camara",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold)),
          Text("Étudiant-ENIAD Berkane"),
          Text("Filière:Intelligence Artificielle"),
          SizedBox(height: 20),
          Container(
            width: 380,
            child: Divider(
              thickness: 1.5,
              color: Colors.grey,
            ),
          ),

          Column(
            children: [
              ListTile(
                leading: Icon(Icons.email),
                title: Text("n.camara@ump.ac.ma"),
              ),
              ListTile(
                leading: Icon(Icons.phone),
                title: Text("+212 6 77 77 77 77"),
              ),
              ListTile(
                leading: Icon(Icons.location_on),
                title: Text("Berkane,Maroc"),
              ),
            ],
          )
        ],
      ),
    );
  }
}
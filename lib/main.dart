import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const SmartShop());
}

//================= Main App =================//
class SmartShop extends StatelessWidget {
  const SmartShop({super.key});
  @override
  Widget build (BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Poppins',
      ),
      home: HomePage(),
    );
  }

}




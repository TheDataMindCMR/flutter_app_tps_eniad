import 'package:flutter/material.dart';
import 'package:smartshop/pages/home_page.dart';
import 'package:smartshop/pages/mainscreen.dart';

void main() {
  runApp(const SmartShop());
}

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
      home: const MainScreen(),
    );
  }

}




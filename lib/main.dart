import 'package:flutter/material.dart';
import 'homePage/homePage_screen.dart';

void main() {
  runApp(const PortAppfolio());
}

class PortAppfolio extends StatelessWidget {
  const PortAppfolio({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portafolio Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,      
      ),
      home: const HomepageScreen(),
    );
  }
}




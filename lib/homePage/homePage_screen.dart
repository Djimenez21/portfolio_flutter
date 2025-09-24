import 'package:flutter/material.dart';
import 'package:portaapfolio/proyectos/yes_no_app/yes_no_app_screen.dart';

class HomepageScreen extends StatelessWidget {
  const HomepageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Portafolio Flutter'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.count(crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        children: [
          _buildCard('ChatBot', const YesNoAppScreen(), context),
          // _buildCard('Mini TikTok', const  TiktokPage() context),
          // _buildCard('Herramientas de soporte', const PasantiasPage() context),
          // _buildCard('Curriculum', const CVpage(), context),          
        ],
        ),
        ),
    );
  }
  Widget _buildCard(String title, Widget page, BuildContext context){
    return InkWell(
      onTap: () {
        Navigator.push(
          context, 
          MaterialPageRoute(builder: (_)=> page),
          );
      },
    
    child: Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );
  }
}

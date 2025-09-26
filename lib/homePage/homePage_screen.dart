import 'package:flutter/material.dart';
import 'package:portaapfolio/proyectos/yes_no_app/yes_no_app_screen.dart';

class HomepageScreen extends StatelessWidget {
  const HomepageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Portafolio Flutter', 
        style: TextStyle(
          fontSize: 35, 
          fontWeight: FontWeight.bold, 
          color: Color.fromARGB(203, 121, 121, 121)
          )
            ),
        centerTitle: true,
      ),
      
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background2.jpeg'),
            fit: BoxFit.cover,
            )
        ),
        
        child: Padding(
          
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
      color: const Color.fromARGB(129, 4, 99, 176),
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/fondo_chatbot_bg.png'),
            fit: BoxFit.scaleDown,
            )
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [             
              Text(
                "ChatBot",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                )
              )
            ]
            
          ),
        ),
      ),
    ),
  );
  }
}

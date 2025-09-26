import 'package:flutter/material.dart';
import 'package:portaapfolio/proyectos/yes_no_app/domain/entities/message.dart';
import 'package:portaapfolio/proyectos/yes_no_app/presentation/provider/chat_provider.dart';
import 'package:portaapfolio/proyectos/yes_no_app/presentation/widgets/chat/her_message_bubble.dart';
import 'package:portaapfolio/proyectos/yes_no_app/presentation/widgets/chat/my_message_bubble.dart';
import 'package:portaapfolio/proyectos/yes_no_app/presentation/widgets/shared/message_field_box.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.transparent,
        title: Row(
          children: [
              const Padding(
             padding: EdgeInsets.all(4.0),
              child: CircleAvatar(
                
                backgroundImage: AssetImage('assets/images/fondo_chatbot.jpg'),       
           ),
        ),
          const Text('ChatBot', style: TextStyle(color: Colors.white),),
          ],
        ),
        
        centerTitle: false,
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('assets/images/background2.jpeg'),
          fit: BoxFit.cover)
        ),
        child: _ChatView()),
      backgroundColor: const Color.fromRGBO(3, 77, 247, 1),
      
    );
  }
}

class _ChatView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
                child: ListView.builder(
                  controller: chatProvider.chatScrollController,
                    itemCount: chatProvider.messageList.length,
                    itemBuilder: (context, index) {
                      final message = chatProvider.messageList[index];
                       
                      return (message.fromWho == FromWho.hers)
                          ? HerMessageBubble( message: message )
                          : MyMessageBubble( message: message );
                    })),

            /// Caja de texto de mensajes
            MessageFieldBox(
              // onValue: (value) => chatProvider.sendMessage(value),
              onValue: chatProvider.sendMessage,
            ),
          ],
        ),
      ),
    );
  }
}
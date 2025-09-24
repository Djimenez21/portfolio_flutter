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
      appBar: AppBar(
        title: Row(
          children: [
              const Padding(
             padding: EdgeInsets.all(4.0),
              child: CircleAvatar(
              backgroundImage: NetworkImage(
                'https://static.wikia.nocookie.net/lossimpson/images/8/89/Linguo.gif/revision/latest?cb=20120307002128&path-prefix=es'),
          ),
        ),
          const Text('Linguo'),
          ],
        ),
        
        centerTitle: false,
      ),
      body: _ChatView(),
      backgroundColor: const Color.fromARGB(255, 46, 107, 48),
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
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'config/theme/app_theme.dart';
import 'presentation/provider/chat_provider.dart';
import 'presentation/screen/chat/chat_screen.dart';

class YesNoAppScreen extends StatelessWidget {
  const YesNoAppScreen({super.key});

  @override
  Widget build(BuildContext context){
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatProvider()),
      ],
      child: const ChatScreen(),
      
      );
  }
}
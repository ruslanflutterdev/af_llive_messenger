import 'package:af_llive_messenger/screens/verification_screen.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AF Chat'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => VerificationScreen()),
              );
            },
            icon: Icon(Icons.logout),
            tooltip: 'Выйти',
          ),
        ],
      ),
      body: Center(child: Text('Добро пожаловать в чат')),
    );
  }
}

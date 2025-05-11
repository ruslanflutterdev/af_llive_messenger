import 'package:af_llive_messenger/widgets/username_input.dart';
import 'package:flutter/material.dart';
import 'chat_screen.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final TextEditingController _controller = TextEditingController();
  final String correctUsername = 'Ruslan';

  void _verifyUsername() {
    final input = _controller.text.trim();
    if (input == correctUsername) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ChatScreen(username: input)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Неверное имя пользователя'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Экран верификации')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 30),
            UsernameInput(controller: _controller),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _verifyUsername, child: Text('Войти')),
          ],
        ),
      ),
    );
  }
}

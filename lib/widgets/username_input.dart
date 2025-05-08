import 'package:flutter/material.dart';

class UsernameInput extends StatelessWidget {
  final TextEditingController controller;

  const UsernameInput({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.text,
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 24),
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Введите имя пользователя',
      ),
    );
  }
}

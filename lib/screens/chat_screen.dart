import 'package:af_llive_messenger/models/message_model.dart';
import 'package:af_llive_messenger/screens/verification_screen.dart';
import 'package:flutter/material.dart';
import '../repository/message_repository.dart';
import '../widgets/message_input.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final MessageRepository _repository = MessageRepository();
  final List<MessageModel> _messages = [];

  String _author = 'Ruslan';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  Future<void> _loadMessages() async {
    try {
      final messages = await _repository.fetchMessages();
      messages.sort((a, b) => a.datetime!.compareTo(b.datetime!));
      setState(() {
        _messages.clear();
        _messages.addAll(messages);
        _isLoading = false;
      });
    } catch (e) {
      print('Ошибка при загрузке сообщений: $e');
    }
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    try {
      await _repository.sendMessage(text, _author);
      _messageController.clear();
      await _loadMessages(); // обновим список
    } catch (e) {
      print('Ошибка при отправке сообщения: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('AF Chat'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) =>  VerificationScreen()),
              );
            },
            icon:  Icon(Icons.logout),
            tooltip: 'Выйти',
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child:
                _isLoading
                    ?  Center(child: CircularProgressIndicator())
                    : ListView.builder(
                      padding:  EdgeInsets.all(8),
                      itemCount: _messages.length,
                      itemBuilder: (context, index) {
                        final message = _messages[index];
                        final isMine = message.author == _author;
                        return Align(
                          alignment:
                              isMine
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                          child: Container(
                            margin:  EdgeInsets.symmetric(vertical: 4),
                            padding:  EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color:
                                  isMine
                                      ? Colors.lightGreen[200]
                                      : Colors.grey[300],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  message.author,
                                  style:  TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                                 SizedBox(height: 4),
                                Text(message.message),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
          ),
          MessageInput(controller: _messageController, onSend: _sendMessage),
        ],
      ),
    );
  }
}

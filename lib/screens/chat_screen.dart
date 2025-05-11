import 'dart:async';
import 'package:af_llive_messenger/models/message_model.dart';
import 'package:af_llive_messenger/screens/verification_screen.dart';
import 'package:flutter/material.dart';
import '../repository/message_repository.dart';
import '../widgets/message_bubble.dart';
import '../widgets/message_input.dart';

class ChatScreen extends StatefulWidget {
  final String username;

  const ChatScreen({super.key, required this.username});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final MessageRepository _repository = MessageRepository();
  final List<MessageModel> _messages = [];
  late final String _author;
  bool _isLoading = true;
  DateTime? _lastMessageDate;
  Timer? _timer;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _author = widget.username;
    _loadInitialMessages();
    _startMessagePolling();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  void _startMessagePolling() {
    _timer = Timer.periodic(Duration(seconds: 5), (Timer timer) {
      _loadNewMessages();
    });
  }

  Future<void> _loadInitialMessages() async {
    try {
      final messages = await _repository.fetchMessages();
      messages.sort((a, b) => a.datetime!.compareTo(b.datetime!));
      setState(() {
        _messages.clear();
        _messages.addAll(messages);
        _isLoading = false;
        if (messages.isNotEmpty) {
          _lastMessageDate = messages.last.datetime;
        }
      });
      _scrollToBottom();
    } catch (e) {
      print('Ошибка при загрузке начальных сообщений: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _loadNewMessages() async {
    try {
      final newMessages = await _repository.fetchMessages(
        after: _lastMessageDate,
      );
      if (newMessages.isNotEmpty) {
        newMessages.sort((a, b) => a.datetime!.compareTo(b.datetime!));
        final previousMessageCount = _messages.length;
        setState(() {
          _messages.addAll(newMessages);
          _lastMessageDate = newMessages.last.datetime;
        });
        if (_messages.length > previousMessageCount) {
          _scrollToBottom();
        }
      }
    } catch (e) {
      print('Ошибка при загрузке новых сообщений: $e');
    }
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    try {
      await _repository.sendMessage(text, _author);
      _messageController.clear();
    } catch (e) {
      print('Ошибка при отправке сообщения: $e');
    }
  }

  void _scrollToBottom({bool force = false}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;

      final maxScroll = _scrollController.position.maxScrollExtent;
      final currentScroll = _scrollController.position.pixels;
      final atBottom = (maxScroll - currentScroll).abs() < 50;

      if (atBottom || force) {
        _scrollController.animateTo(
          maxScroll,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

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
                MaterialPageRoute(builder: (_) => VerificationScreen()),
              );
            },
            icon: Icon(Icons.logout),
            tooltip: 'Выйти',
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child:
            _isLoading
                ? Center(child: CircularProgressIndicator())
                : ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.all(8),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final isMine = message.author == _author;
                return Align(
                  alignment:
                  isMine
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: MessageBubble(
                    key: ValueKey(message.id),
                    message: message,
                    isMine: isMine,
                    currentUsername: _author,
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
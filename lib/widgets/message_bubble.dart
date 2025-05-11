import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/message_model.dart';

class MessageBubble extends StatelessWidget {
  final MessageModel message;
  final bool isMine;
  final String currentUsername;

  const MessageBubble({
    super.key,
    required this.message,
    required this.isMine,
    required this.currentUsername,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isMine ? Colors.lightGreen[200] : Colors.grey[300];
    final textColor = Colors.black87;
    final BorderRadius borderRadius =
        isMine
            ? BorderRadius.only(
              topLeft: Radius.circular(12),
              bottomLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            )
            : BorderRadius.only(
              topRight: Radius.circular(12),
              bottomRight: Radius.circular(12),
              topLeft: Radius.circular(12),
            );
    final textAlign = isMine ? TextAlign.right : TextAlign.left;

    return Container(
      margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: borderRadius,
      ),
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.7,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message.author,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.black54,
            ),
            textAlign: textAlign,
          ),
          SizedBox(height: 4),
          Text(
            message.message,
            style: TextStyle(color: textColor),
            textAlign: textAlign,
          ),
          if (message.datetime != null)
            Align(
              alignment: isMine ? Alignment.bottomRight : Alignment.bottomLeft,
              child: Text(
                DateFormat('dd.MM.yyyy HH:mm').format(message.datetime!),
                style: TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ),
        ],
      ),
    );
  }
}

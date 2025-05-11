import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/message_model.dart';

class MessageRepository {
  final String baseUrl = 'http://146.185.154.90:8000/messages';

  Future<List<MessageModel>> fetchMessages({DateTime? after}) async {
    final Uri uri;
    if (after != null) {
      final formattedDate = after.toIso8601String();
      uri = Uri.parse('$baseUrl?after=$formattedDate');
    } else {
      uri = Uri.parse(baseUrl);
    }
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList
          .map((json) => MessageModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Не удалось загрузить сообщения');
    }
  }

  Future<void> sendMessage(String message, String author) async {
    final uri = Uri.parse(baseUrl);
    final response = await http.post(
      uri,
      body: {
        'message': message,
        'author': author,
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Ошибка при отправке сообщения');
    }
  }
}

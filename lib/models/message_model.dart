class MessageModel {
  final String id;
  final String message;
  final String author;
  final DateTime? datetime;

  MessageModel({
    required this.id,
    required this.message,
    required this.author,
    required this.datetime,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    final dateTimeString = json['datetime'];
    DateTime? localDateTime;
    if (dateTimeString != null) {
      try {
        localDateTime = DateTime.parse(dateTimeString).toLocal();
      } catch (e) {
        print('Ошибка при парсинге даты: $e, строка: $dateTimeString');
        localDateTime = null;
      }
    }
    return MessageModel(
      id: json['_id'] ?? '',
      message: json['message'] ?? '',
      author: json['author'] ?? '',
      datetime: localDateTime,
    );
  }

  Map<String, dynamic> toJson() {
    return {'message': message, 'author': author};
  }

  MessageModel copyWith({
    String? id,
    String? message,
    String? author,
    DateTime? datetime,
  }) {
    return MessageModel(
      id: id ?? this.id,
      message: message ?? this.message,
      author: author ?? this.author,
      datetime: datetime ?? this.datetime,
    );
  }
}

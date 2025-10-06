class Chat {
  final String id;
  final List<String> participants;
  final String lastMessage;
  final DateTime lastMessageTime;
  final bool isFavorite;
  final ChatStatus status;
  final List<Message> messages;

  Chat({
    required this.id,
    required this.participants,
    required this.lastMessage,
    required this.lastMessageTime,
    this.isFavorite = false,
    this.status = ChatStatus.active,
    required this.messages,
  });

  factory Chat.fromJson(Map<String, dynamic> json) {
    return Chat(
      id: json['id'],
      participants: List<String>.from(json['participants']),
      lastMessage: json['lastMessage'],
      lastMessageTime: DateTime.parse(json['lastMessageTime']),
      isFavorite: json['isFavorite'] ?? false,
      status: ChatStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => ChatStatus.active,
      ),
      messages: (json['messages'] as List?)
          ?.map((e) => Message.fromJson(e))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'participants': participants,
      'lastMessage': lastMessage,
      'lastMessageTime': lastMessageTime.toIso8601String(),
      'isFavorite': isFavorite,
      'status': status.name,
      'messages': messages.map((e) => e.toJson()).toList(),
    };
  }
}

class Message {
  final String id;
  final String senderId;
  final String content;
  final DateTime timestamp;
  final MessageType type;
  final bool isTranslated;
  final String? originalLanguage;
  final String? translatedContent;

  Message({
    required this.id,
    required this.senderId,
    required this.content,
    required this.timestamp,
    this.type = MessageType.text,
    this.isTranslated = false,
    this.originalLanguage,
    this.translatedContent,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      senderId: json['senderId'],
      content: json['content'],
      timestamp: DateTime.parse(json['timestamp']),
      type: MessageType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => MessageType.text,
      ),
      isTranslated: json['isTranslated'] ?? false,
      originalLanguage: json['originalLanguage'],
      translatedContent: json['translatedContent'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'senderId': senderId,
      'content': content,
      'timestamp': timestamp.toIso8601String(),
      'type': type.name,
      'isTranslated': isTranslated,
      'originalLanguage': originalLanguage,
      'translatedContent': translatedContent,
    };
  }
}

enum ChatStatus { active, archived, blocked }

enum MessageType { text, image, audio, video, sticker }

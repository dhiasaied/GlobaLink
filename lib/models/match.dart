class Match {
  final String id;
  final List<String> participants;
  final DateTime matchedAt;
  final MatchType type;
  final bool isActive;

  Match({
    required this.id,
    required this.participants,
    required this.matchedAt,
    required this.type,
    this.isActive = true,
  });

  factory Match.fromJson(Map<String, dynamic> json) {
    return Match(
      id: json['id'],
      participants: List<String>.from(json['participants']),
      matchedAt: DateTime.parse(json['matchedAt']),
      type: MatchType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => MatchType.like,
      ),
      isActive: json['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'participants': participants,
      'matchedAt': matchedAt.toIso8601String(),
      'type': type.name,
      'isActive': isActive,
    };
  }
}

class SwipeAction {
  final String targetUserId;
  final SwipeType type;
  final DateTime timestamp;

  SwipeAction({
    required this.targetUserId,
    required this.type,
    required this.timestamp,
  });

  factory SwipeAction.fromJson(Map<String, dynamic> json) {
    return SwipeAction(
      targetUserId: json['targetUserId'],
      type: SwipeType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => SwipeType.pass,
      ),
      timestamp: DateTime.parse(json['timestamp']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'targetUserId': targetUserId,
      'type': type.name,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}

class SuperLike {
  final String id;
  final String senderId;
  final String receiverId;
  final DateTime createdAt;
  final bool isUsed;

  SuperLike({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.createdAt,
    this.isUsed = false,
  });

  factory SuperLike.fromJson(Map<String, dynamic> json) {
    return SuperLike(
      id: json['id'],
      senderId: json['senderId'],
      receiverId: json['receiverId'],
      createdAt: DateTime.parse(json['createdAt']),
      isUsed: json['isUsed'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'senderId': senderId,
      'receiverId': receiverId,
      'createdAt': createdAt.toIso8601String(),
      'isUsed': isUsed,
    };
  }
}

enum MatchType { like, superLike, mutual }

enum SwipeType { like, pass, superLike }

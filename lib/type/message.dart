class Message {
  final String role; // "user" or "assistant"
  final String text;
  final DateTime timestamp;

  Message({
    required this.role,
    required this.text,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    "role": role,
    "text": text,
    "timestamp": timestamp.toIso8601String(),
  };

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      role: json["role"],
      text: json["text"],
      timestamp: DateTime.parse(json["timestamp"]),
    );
  }
}


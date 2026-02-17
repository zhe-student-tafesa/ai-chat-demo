import 'dart:convert';
import 'package:ai_demo_gemini/type/message.dart';
import 'package:http/http.dart' as http;

class AIService {
  static const API_KEY = "AQ.Ab     ******************      ZUx76w";

  static Future<String> sendMessage(String message) async {
    final url =
        "https://aiplatform.googleapis.com/v1/publishers/google/models/gemini-2.5-flash-lite:streamGenerateContent?key=${API_KEY}";

    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "contents": [
          {
            "role": "user",   // ✅
            "parts": [
              {"text": message}
            ]
          }
        ]
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      print("data: ");
      print(data);
      final result = data
          .map((resp) => resp["candidates"][0]["content"]["parts"][0]["text"])
          .where((text) => text.trim().isNotEmpty && text.trim() != "**") // Ignore empty or placeholder spaces
          .join(""); // Connect to form a complete answer

      return result; // => " answer "
    } else {
      print(data);
      throw Exception("Failed to get response");
    }
  }

  static Future<String> generateChatSummary(List<Message> messages) async {
    /// important !!!!
    final prompt = """
        You are the conversation summary assistant. Please summarize the following chat in English, in no more than 250 characters:
        
        ${messages.map((m) => "${m.role}: ${m.text}").join("\n")}
        """;

    return await AIService.sendMessage(prompt);
  }
}

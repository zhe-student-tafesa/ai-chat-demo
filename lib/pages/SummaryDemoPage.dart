import 'package:ai_demo_gemini/service/ai_service.dart';
import 'package:flutter/material.dart';

import '../type/message.dart';

List<Message> mockMessages = [
  Message(role: "user", text: "I've been under a lot of stress lately and haven't been sleeping well."),
  Message(role: "assistant", text: "You can try exercising and reducing your caffeine intake."),
  Message(role: "user", text: "What are some ways to relax?"),
  Message(role: "assistant", text: "Meditation, deep breathing, and listening to light music are all effective."),
];


class SummaryDemoPage extends StatefulWidget {
  const SummaryDemoPage({super.key});

  @override
  State<SummaryDemoPage> createState() => _SummaryDemoPageState();
}

class _SummaryDemoPageState extends State<SummaryDemoPage> {
  String summary = "";
  bool loading = false;

  Future<void> summarize() async {
    setState(() => loading = true);

    final result = await AIService.generateChatSummary(mockMessages);

    setState(() {
      summary = result;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Dialogue Summary")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: summarize,
              child: const Text("Generate summary"),
            ),
            const SizedBox(height: 20),
            loading
                ? const CircularProgressIndicator()
                : Text(
              summary.isEmpty ? "Click the button to generate a summary." : summary,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

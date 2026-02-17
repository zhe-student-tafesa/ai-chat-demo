import 'package:ai_demo_gemini/pages/SummaryDemoPage.dart';
import 'package:flutter/material.dart';
import 'service/ai_service.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: ChatPage());
  }
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final controller = TextEditingController();
  String response = "";
  bool loading = false;

  void send() async {
    setState(() => loading = true);

    final result = await AIService.sendMessage(controller.text);

    setState(() {
      response = result;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Chat Assistant")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: controller),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: send, child: const Text("Send")),
            const SizedBox(height: 20),
            loading
                ? const CircularProgressIndicator()
                : Text(response),
            loading ? Text("") : ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SummaryDemoPage(),
                  ),
                );
              },
              child: const Text("AI总结"),
            )
          ],
        ),
      ),
    );
  }
}

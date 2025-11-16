import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:mindful_track/core/api_keys.dart';

class ChatScreen extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];
  late GenerativeModel _model;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: ApiKeys.geminiKey,
    );
  }

  Future<void> _sendMessage() async {
    String userMsg = _controller.text.trim();
    if (userMsg.isEmpty) return;

    setState(() {
      _messages.add({"role": "user", "text": userMsg});
      _loading = true;
    });
    _controller.clear();

    try {
      final response = await _model.generateContent([
        Content.text("""You are a calm, supportive mental wellness assistant.
Rules:
1. Be empathetic & positive
2. Suggest techniques — NO MEDICAL DIAGNOSIS
3. Recommend professional help if necessary
4. Use concise responses

User message: $userMsg""")
      ]);

      setState(() {
        _messages
            .add({"role": "bot", "text": response.text ?? "I'm here for you."});
      });
    } catch (e) {
      setState(() {
        _messages.add(
            {"role": "bot", "text": "Sorry, I couldn't respond. Try again."});
      });
    }

    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Wellness AI Companion"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(12),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final isUser = msg["role"] == "user";
                return Align(
                  alignment:
                      isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 5),
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isUser ? Colors.blueAccent : Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      msg["text"]!,
                      style: TextStyle(
                          color: isUser ? Colors.white : Colors.black),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_loading)
            Padding(
              padding: EdgeInsets.all(10),
              child: Text("Bot is typing...",
                  style: TextStyle(color: Colors.grey)),
            ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    hintText: "Ask anything...",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.send, color: Colors.deepPurple),
                onPressed: _sendMessage,
              )
            ],
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}

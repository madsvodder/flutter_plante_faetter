import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class OllamaChatPage extends StatefulWidget {
  const OllamaChatPage({super.key});

  @override
  State<OllamaChatPage> createState() => _OllamaChatPageState();
}

class _OllamaChatPageState extends State<OllamaChatPage> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final String baseUrl = "http://10.176.210.220:11434"; //

  List<Map<String, String>> messages = [];
  bool isLoading = false;

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    setState(() {
      messages.add({"role": "user", "content": text});
      messages.add({"role": "assistant", "content": ""});
      isLoading = true;
    });

    _controller.clear();
    scrollToBottom();

    final request = http.Request(
      'POST',
      Uri.parse('$baseUrl/api/chat'),
    );

    request.headers['Content-Type'] = 'application/json';
    request.body = jsonEncode({
      "model": "llama3",
      "messages": messages.where((m) => m["content"]!.isNotEmpty).toList(),
      "stream": true
    });

    try {
      final response = await request.send();

      String buffer = "";

      await for (final chunk in response.stream.transform(utf8.decoder)) {
        buffer += chunk;

        // Ollama sends newline-delimited JSON
        final lines = buffer.split("\n");

        for (int i = 0; i < lines.length - 1; i++) {
          final line = lines[i].trim();
          if (line.isEmpty) continue;

          try {
            final data = jsonDecode(line);
            final content = data["message"]?["content"];

            if (content != null) {
              setState(() {
                messages.last["content"] =
                    (messages.last["content"] ?? "") + content;
              });
              scrollToBottom();
            }
          } catch (_) {
            // ignore partial JSON
          }
        }

        buffer = lines.last;
      }
    } catch (e) {
      setState(() {
        messages.last["content"] = "Error: $e";
      });
    }

    setState(() {
      isLoading = false;
    });

    scrollToBottom();
  }

  void scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  Widget buildMessage(Map<String, String> msg) {
    final isUser = msg["role"] == "user";

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.all(12),
        constraints: const BoxConstraints(maxWidth: 300),
        decoration: BoxDecoration(
          color: isUser ? Colors.blue : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          msg["content"] ?? "",
          style: TextStyle(
            color: isUser ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget buildInputArea() {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        color: Colors.grey.shade200,
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                onSubmitted: sendMessage,
                decoration: const InputDecoration(
                  hintText: "Type a message...",
                  border: InputBorder.none,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.send),
              onPressed: () => sendMessage(_controller.text),
            )
          ],
        ),
      ),
    );
  }

  Widget buildLoading() {
    if (!isLoading) return const SizedBox();

    return const Padding(
      padding: EdgeInsets.all(8.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: CircularProgressIndicator(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ollama Chat"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              controller: _scrollController,
              children: [
                ...messages.map(buildMessage),
                buildLoading(),
              ],
            ),
          ),
          buildInputArea(),
        ],
      ),
    );
  }
}
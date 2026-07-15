// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、チャット画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'bot/chat_screen.dart';

void main() {
  runApp(const ChatBotApp());
}

class ChatBotApp extends StatelessWidget {
  const ChatBotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'chatgpt bot',
      debugShowCheckedModeBanner: false, // 右上のDEBUG帯を消す
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const ChatScreen(),
    );
  }
}

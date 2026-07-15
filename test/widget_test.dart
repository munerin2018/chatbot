// 入力→送信で返事が出ることを確認する簡単なテストです。

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chatbot/main.dart';

void main() {
  testWidgets('メッセージを送ると計算の返事が出る', (WidgetTester tester) async {
    await tester.pumpWidget(const ChatBotApp());

    await tester.enterText(find.byType(TextField), '2+3');
    await tester.tap(find.byIcon(Icons.send));
    await tester.pumpAndSettle();

    // 計算結果「= 5」を含む返事
    expect(find.textContaining('= 5'), findsOneWidget);
  });
}

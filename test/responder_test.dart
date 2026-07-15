// 応答ロジック（responder.dart）の自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:chatbot/bot/responder.dart';

void main() {
  test('空文字は話しかけを促す', () {
    expect(respond('   '), '何か話しかけてね！');
  });

  group('計算', () {
    test('足し算', () {
      expect(respond('2+3'), contains('= 5'));
    });
    test('かけ算（×も可）', () {
      expect(respond('4×5'), contains('= 20'));
    });
    test('0で割るとエラー文', () {
      expect(respond('1/0'), contains('割る'));
    });
  });

  group('時刻・日付', () {
    test('時刻を聞くと時分を答える', () {
      final r = respond('今何時？', now: DateTime(2026, 6, 25, 14, 5));
      expect(r, contains('14時05分'));
    });
    test('日付を聞くと月日を答える', () {
      final r = respond('今日は？', now: DateTime(2026, 6, 25));
      expect(r, contains('6月25日'));
    });
  });

  group('定型', () {
    test('名前', () {
      expect(respond('名前は？'), contains('ちゃっとぼっと'));
    });
    test('お礼', () {
      expect(respond('ありがとう'), 'どういたしまして！');
    });
  });
}

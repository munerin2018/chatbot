// =============================================================
// responder.dart
// チャットボットの「応答を作る」処理だけを集めた純粋ロジック。
// 外部APIは使わず、入力の内容から決まったルールで返事を組み立てます。
// 画面には触れないので、自動テストもしやすくなっています。
//
// respond(入力, now, rng) で返事の文字列を返します。
//   now … 時刻/日付の返答に使う（省略すると現在時刻）
//   rng … ランダムな返答に使う（省略すると毎回ランダム）
// =============================================================

import 'dart:math';

// あいさつ・相づちの候補
const List<String> _greetings = ['こんにちは！', 'やあ！', 'どうも！'];
const List<String> _questionReplies = [
  'うーん、むずかしい質問だね。どう思う？',
  'いい質問だね！もう少しヒントある？',
  'なるほど。ぼくは物知りじゃないけど、一緒に考えよう！',
];
const List<String> _fallbacks = [
  'なるほど〜',
  'もっと聞かせて！',
  'そうなんだ！',
  'ふむふむ。',
];
const List<String> _omikuji = ['大吉', '中吉', '小吉', '末吉', '凶'];

// 入力に、いずれかの語が含まれるか
bool _hasAny(String text, List<String> words) {
  for (final w in words) {
    if (text.contains(w)) return true;
  }
  return false;
}

String respond(String input, {DateTime? now, Random? rng}) {
  final t = input.trim();
  if (t.isEmpty) return '何か話しかけてね！';

  final lower = t.toLowerCase();
  final n = now ?? DateTime.now();
  final r = rng ?? Random();

  // 計算（例: 2+3, 10 * 4）
  final math = _tryMath(t);
  if (math != null) return math;

  // あいさつ
  if (_hasAny(t, ['こんにちは', 'こんばんは', 'おはよう', 'やあ']) ||
      _hasAny(lower, ['hello', 'hi', 'hey'])) {
    return _greetings[r.nextInt(_greetings.length)];
  }

  // 名前
  if (t.contains('名前') || lower.contains('your name')) {
    return 'ぼくは「ちゃっとぼっと」だよ。よろしくね！';
  }

  // 時刻・日付
  if (t.contains('何時') || t.contains('時間') || lower.contains('time')) {
    return 'いまは ${n.hour}時${n.minute.toString().padLeft(2, '0')}分 だよ';
  }
  if (t.contains('日付') || t.contains('今日') || lower.contains('date')) {
    return '今日は ${n.month}月${n.day}日 だよ';
  }

  // お礼・あいさつ別れ
  if (t.contains('ありがとう') || lower.contains('thank')) {
    return 'どういたしまして！';
  }
  if (t.contains('さようなら') || t.contains('バイバイ') || lower.contains('bye')) {
    return 'またね！いつでも話しかけて〜';
  }

  // 遊び
  if (t.contains('サイコロ') || lower.contains('dice')) {
    return 'サイコロを振ったら… ${1 + r.nextInt(6)} が出たよ！';
  }
  if (t.contains('おみくじ') || t.contains('運勢')) {
    return '今日の運勢は『${_omikuji[r.nextInt(_omikuji.length)]}』！';
  }

  // 質問っぽい
  if (t.endsWith('?') || t.endsWith('？') || t.contains('ですか')) {
    return _questionReplies[r.nextInt(_questionReplies.length)];
  }

  // それ以外（相づち＋オウム返し）
  return '${_fallbacks[r.nextInt(_fallbacks.length)]}「$t」だね。';
}

// 「数字 演算 数字」の形なら計算して返す。違えば null。
String? _tryMath(String text) {
  final m = RegExp(r'^\s*(-?\d+(?:\.\d+)?)\s*([+\-*/×÷])\s*(-?\d+(?:\.\d+)?)\s*$')
      .firstMatch(text);
  if (m == null) return null;

  final a = double.parse(m.group(1)!);
  final b = double.parse(m.group(3)!);
  final op = m.group(2)!;

  double result;
  switch (op) {
    case '+':
      result = a + b;
      break;
    case '-':
      result = a - b;
      break;
    case '*':
    case '×':
      result = a * b;
      break;
    case '/':
    case '÷':
      if (b == 0) return '0で割ることはできないよ！';
      result = a / b;
      break;
    default:
      return null;
  }

  // 整数ならスッキリ表示
  final shown = result == result.roundToDouble()
      ? result.toInt().toString()
      : result.toString();
  return '$text = $shown だよ！';
}

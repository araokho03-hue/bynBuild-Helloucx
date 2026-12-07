import 'dart:math';
import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});
  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizQuestion {
  final int a;
  final int b;
  final List<int> options;
  final int answer;
  _QuizQuestion(this.a, this.b, this.options, this.answer);
}

class _QuizScreenState extends State<QuizScreen> {
  static const int _total = 10;
  late List<_QuizQuestion> _questions;
  int _index = 0;
  int _score = 0;
  int? _selected;
  bool _answered = false;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _generate();
  }

  void _generate() {
    final rnd = Random();
    _questions = List.generate(_total, (_) {
      final a = rnd.nextInt(11) + 2;
      final b = rnd.nextInt(11) + 2;
      final ans = a * b;
      final set = <int>{ans};
      while (set.length < 4) {
        final delta = rnd.nextInt(19) - 9;
        if (delta == 0) continue;
        final v = ans + delta;
        if (v > 0) set.add(v);
      }
      final opts = set.toList()..shuffle(rnd);
      return _QuizQuestion(a, b, opts, ans);
    });
    _index = 0;
    _score = 0;
    _selected = null;
    _answered = false;
    _done = false;
  }

  void _answer(int value) {
    if (_answered) return;
    setState(() {
      _selected = value;
      _answered = true;
      if (value == _questions[_index].answer) _score++;
    });
    Future.delayed(const Duration(milliseconds: 850), () {
      if (!mounted) return;
      setState(() {
        if (_index < _total - 1) {
          _index++;
          _selected = null;
          _answered = false;
        } else {
          _done = true;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('اختبر نفسك'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _done ? _results() : _quiz(),
    );
  }

  Widget _quiz() {
    final q = _questions[_index];
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'سؤال ${_index + 1} / $_total',
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'النقاط: $_score',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: (_index + 1) / _total,
              minHeight: 8,
              backgroundColor: Colors.white.withOpacity(0.08),
              valueColor: const AlwaysStoppedAnimation(Color(0xFF6C63FF)),
            ),
          ),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 32),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6C63FF), Color(0xFFFF6B9D)],
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6C63FF).withOpacity(0.4),
                  blurRadius: 30,
                  offset: const Offset(0, 15),
                ),
              ],
            ),
            child: Text(
              '${q.a} × ${q.b} = ?',
              style: const TextStyle(
                fontSize: 46,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.7,
              children:
                  q.options.map((opt) => _option(opt, q.answer)).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _option(int value, int correct) {
    Color bg = Colors.white.withOpacity(0.06);
    Color border = Colors.white.withOpacity(0.1);
    Color text = Colors.white;
    if (_answered) {
      if (value == correct) {
        bg = const Color(0xFF00D4AA).withOpacity(0.25);
        border = const Color(0xFF00D4AA);
        text = const Color(0xFF00E5C0);
      } else if (value == _selected) {
        bg = const Color(0xFFFF5252).withOpacity(0.25);
        border = const Color(0xFFFF5252);
        text = const Color(0xFFFF8A80);
      }
    }
    return GestureDetector(
      onTap: _answered ? null : () => _answer(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: border, width: 2),
        ),
        child: Center(
          child: Text(
            '$value',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: text,
            ),
          ),
        ),
      ),
    );
  }

  Widget _results() {
    final pct = (_score / _total * 100).round();
    String msg;
    IconData icon;
    Color color;
    if (pct >= 90) {
      msg = 'مذهل! أنت بطل جدول الضرب 🏆';
      icon = Icons.emoji_events_rounded;
      color = const Color(0xFFFFD54F);
    } else if (pct >= 70) {
      msg = 'أداء رائع، واصل التقدم!';
      icon = Icons.star_rounded;
      color = const Color(0xFF00D4AA);
    } else if (pct >= 50) {
      msg = 'جيد، لكن يمكنك الأفضل';
      icon = Icons.thumb_up_rounded;
      color = const Color(0xFF6C63FF);
    } else {
      msg = 'تحتاج مزيدًا من التدريب';
      icon = Icons.refresh_rounded;
      color = const Color(0xFFFF6B9D);
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Icon(icon, size: 100, color: color),
          const SizedBox(height: 20),
          Text(
            '$_score / $_total',
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            '$pct%',
            style: TextStyle(
              fontSize: 24,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            msg,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, color: Colors.white70),
          ),
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => setState(_generate),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6C63FF),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'إعادة المحاولة',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: Colors.white.withOpacity(0.2)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'رجوع',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

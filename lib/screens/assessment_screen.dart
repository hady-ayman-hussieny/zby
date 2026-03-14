import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class AssessmentScreen extends StatefulWidget {
  const AssessmentScreen({super.key});
  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends State<AssessmentScreen> {
  int _questionIndex = 4; // 0-based, showing Q5
  int _selectedAnswer = 0;
  final int _totalQuestions = 20;

  final _questions = [
    {
      'cat': '🗣️ Communication',
      'text': 'Does your child look at you when you call his/her name?',
      'hint': 'Observe in a quiet setting. You can call their name up to 3 times before answering.',
      'answers': [
        {'emoji': '✅', 'text': 'YES', 'sub': 'Consistently looks when called'},
        {'emoji': '❌', 'text': 'NO', 'sub': 'Rarely or never responds'},
        {'emoji': '🤔', 'text': 'SOMETIMES', 'sub': 'Responds inconsistently'},
      ],
    },
    {
      'cat': '🗣️ Communication',
      'text': 'How easy is it to get eye contact with your child?',
      'hint': 'Try during a calm, one-on-one interaction.',
      'answers': [
        {'emoji': '✅', 'text': 'EASY', 'sub': 'Naturally maintains eye contact'},
        {'emoji': '😓', 'text': 'DIFFICULT', 'sub': 'Rarely makes eye contact'},
        {'emoji': '🤔', 'text': 'SOMETIMES', 'sub': 'Depends on the situation'},
      ],
    },
  ];

  final _cats = [
    {'label': '✓ Basic Info', 'state': 'done'},
    {'label': '🗣️ Communication', 'state': 'active'},
    {'label': '🤸 Motor', 'state': 'todo'},
    {'label': '🧩 Cognitive', 'state': 'todo'},
    {'label': '👋 Social', 'state': 'todo'},
  ];

  void _next() {
    if (_questionIndex < _totalQuestions - 1) {
      setState(() {
        _questionIndex++;
        _selectedAnswer = -1;
      });
    }
  }

  void _back() {
    if (_questionIndex > 0) setState(() => _questionIndex--);
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_questionIndex % _questions.length];
    final progress = (_questionIndex + 1) / _totalQuestions;

    return Scaffold(
      backgroundColor: AppColors.navy,
      body: Column(
        children: [
          // ── Header ──
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.navy, Color(0xFF2D4080)],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: _back,
                      child: Row(children: [
                        const Icon(Icons.arrow_back_ios_new,
                            color: Colors.white54, size: 16),
                        const SizedBox(width: 4),
                        Text('Back',
                          style: GoogleFonts.nunito(
                            fontSize: 13, fontWeight: FontWeight.w800,
                            color: Colors.white54)),
                      ]),
                    ),
                    const SizedBox(height: 16),
                    // Progress
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Child Assessment',
                          style: GoogleFonts.nunito(
                            fontSize: 13, fontWeight: FontWeight.w800,
                            color: Colors.white70)),
                        Text('${_questionIndex + 1} / $_totalQuestions',
                          style: GoogleFonts.nunito(
                            fontSize: 15, color: AppColors.orange)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.white12,
                        valueColor: AlwaysStoppedAnimation(AppColors.orange),
                        minHeight: 6,
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Category badges
                    Wrap(
                      spacing: 6, runSpacing: 6,
                      children: _cats.map((c) {
                        Color bg, fg;
                        if (c['state'] == 'done') {
                          bg = AppColors.green.withValues(alpha: 0.15);
                          fg = const Color(0xFF4ADE80);
                        } else if (c['state'] == 'active') {
                          bg = AppColors.orange.withValues(alpha: 0.2);
                          fg = AppColors.orange;
                        } else {
                          bg = Colors.white.withValues(alpha: 0.07);
                          fg = Colors.white30;
                        }
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Text(c['label']!,
                            style: GoogleFonts.nunito(
                              fontSize: 10, fontWeight: FontWeight.w800,
                              color: fg)),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Questions ──
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 20, 18, 16),
              child: Column(
                children: [
                  // Main question card
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [BoxShadow(
                        color: Colors.black26,
                        blurRadius: 32, offset: const Offset(0, 8))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            color: AppColors.orange.withValues(alpha: 0.1),
                            border: Border.all(
                                color: AppColors.orange.withValues(alpha: 0.3)),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Text(q['cat'] as String,
                            style: GoogleFonts.nunito(
                              fontSize: 11, fontWeight: FontWeight.w800,
                              color: AppColors.orangeDark)),
                        ),
                        const SizedBox(height: 12),
                        Text('Question ${_questionIndex + 1} of $_totalQuestions',
                          style: GoogleFonts.nunito(
                            fontSize: 11, fontWeight: FontWeight.w800,
                            color: AppColors.t3)),
                        const SizedBox(height: 6),
                        Text(q['text'] as String,
                          style: GoogleFonts.nunito(
                            fontSize: 18, color: AppColors.t1, height: 1.4)),
                        const SizedBox(height: 8),
                        Text(q['hint'] as String,
                          style: GoogleFonts.nunito(
                            fontSize: 12, color: AppColors.t2,
                            fontWeight: FontWeight.w600, height: 1.6)),

                        const SizedBox(height: 18),
                        // Answers
                        ...(q['answers'] as List).asMap().entries.map((e) {
                          final i = e.key;
                          final a = e.value as Map<String, String>;
                          final sel = _selectedAnswer == i;
                          return GestureDetector(
                            onTap: () => setState(() => _selectedAnswer = i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: sel
                                    ? AppColors.orange.withValues(alpha: 0.06)
                                    : Colors.transparent,
                                border: Border.all(
                                  color: sel ? AppColors.orange : AppColors.divider,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(children: [
                                // Radio
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  width: 20, height: 20,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: sel ? AppColors.orange : Colors.transparent,
                                    border: Border.all(
                                      color: sel ? AppColors.orange : AppColors.divider,
                                      width: 2,
                                    ),
                                  ),
                                  child: sel
                                      ? Center(child: Container(
                                          width: 8, height: 8,
                                          decoration: const BoxDecoration(
                                            color: Colors.white,
                                            shape: BoxShape.circle)))
                                      : null,
                                ),
                                const SizedBox(width: 12),
                                Text(a['emoji']!,
                                  style: const TextStyle(fontSize: 22)),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(a['text']!,
                                      style: GoogleFonts.nunito(
                                        fontSize: 14, fontWeight: FontWeight.w800,
                                        color: AppColors.t1)),
                                    Text(a['sub']!,
                                      style: GoogleFonts.nunito(
                                        fontSize: 11, fontWeight: FontWeight.w600,
                                        color: AppColors.t3)),
                                  ],
                                ),
                              ]),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Next question preview (faded)
                  Opacity(
                    opacity: 0.3,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Question ${_questionIndex + 2} of $_totalQuestions',
                            style: GoogleFonts.nunito(
                              fontSize: 11, fontWeight: FontWeight.w800,
                              color: AppColors.t3)),
                          const SizedBox(height: 6),
                          Text(
                            (_questions[(_questionIndex + 1) % _questions.length]['text'] as String),
                            style: GoogleFonts.nunito(
                              fontSize: 16, color: AppColors.t1)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),

          // ── Navigation ──
          Container(
            padding: EdgeInsets.fromLTRB(
                18, 12, 18, MediaQuery.of(context).padding.bottom + 16),
            color: AppColors.navy,
            child: Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _back,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white70,
                    side: BorderSide(color: Colors.white12),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50)),
                  ),
                  child: Text('← Back',
                    style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w800, fontSize: 14)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: _next,
                  child: Text('Next →',
                    style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w900, fontSize: 14)),
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

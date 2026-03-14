import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'main_screen.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});
  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _controllers = List.generate(4, (_) => TextEditingController());
  final _focusNodes = List.generate(4, (_) => FocusNode());
  int _seconds = 154;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
    _focusNodes[0].requestFocus();
    _controllers[0].text = '3';
    _controllers[1].text = '7';
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_seconds > 0) setState(() => _seconds--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _controllers) c.dispose();
    for (final f in _focusNodes) f.dispose();
    super.dispose();
  }

  String get _timerStr {
    final m = _seconds ~/ 60;
    final s = _seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  bool get _isFilled => _controllers.every((c) => c.text.isNotEmpty);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ── Top gradient ──
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.teal, AppColors.sky],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 44),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back_ios_new,
                            color: Colors.white, size: 20),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Enter your',
                      style: GoogleFonts.nunito(
                        fontSize: 24, color: Colors.white)),
                    Text('Verification Code',
                      style: GoogleFonts.nunito(
                        fontSize: 24, color: Colors.white)),
                    const SizedBox(height: 8),
                    Text('📱  Sent to +20 *** *** 4892',
                      style: GoogleFonts.nunito(
                        fontSize: 13, color: Colors.white70,
                        fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ),
          ),

          // ── Body ──
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: Column(
                children: [
                  // Info box
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.bg,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        const Text('✉️', style: TextStyle(fontSize: 24)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'We sent a 4-digit code to your phone number',
                            style: GoogleFonts.nunito(
                              fontSize: 13, fontWeight: FontWeight.w700,
                              color: AppColors.t1),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // OTP boxes
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(4, (i) => _OtpBox(
                      controller: _controllers[i],
                      focusNode: _focusNodes[i],
                      onChanged: (v) {
                        if (v.isNotEmpty && i < 3) {
                          _focusNodes[i + 1].requestFocus();
                        }
                        if (v.isEmpty && i > 0) {
                          _focusNodes[i - 1].requestFocus();
                        }
                        setState(() {});
                      },
                    )),
                  ),
                  const SizedBox(height: 32),

                  // Verify button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isFilled
                          ? () => Navigator.pushReplacement(context,
                              MaterialPageRoute(
                                  builder: (_) => const MainScreen()))
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            _isFilled ? AppColors.orange : AppColors.divider,
                        foregroundColor:
                            _isFilled ? Colors.white : AppColors.t3,
                      ),
                      child: const Text('VERIFY →'),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Resend
                  Text("Didn't receive it?",
                    style: GoogleFonts.nunito(
                      fontSize: 13, fontWeight: FontWeight.w700,
                      color: AppColors.t2)),
                  const SizedBox(height: 8),
                  _seconds > 0
                      ? Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF3E0),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('⏱ ',
                                  style: TextStyle(fontSize: 14)),
                              Text('Resend in $_timerStr',
                                style: GoogleFonts.nunito(
                                  fontSize: 12, fontWeight: FontWeight.w800,
                                  color: AppColors.orangeDark)),
                            ],
                          ),
                        )
                      : TextButton(
                          onPressed: () {
                            setState(() => _seconds = 154);
                            _startTimer();
                          },
                          child: Text('Resend Code',
                            style: GoogleFonts.nunito(
                              fontWeight: FontWeight.w900,
                              color: AppColors.orange)),
                        ),
                  const SizedBox(height: 24),
                  const Divider(color: AppColors.divider),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                            color: AppColors.divider, width: 2),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text('📧  Verify via Email Instead',
                        style: GoogleFonts.nunito(
                          fontSize: 13, fontWeight: FontWeight.w800,
                          color: AppColors.t2)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  const _OtpBox({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64, height: 72, margin: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: controller.text.isNotEmpty
            ? AppColors.orange.withValues(alpha: 0.06) : Colors.white,
        border: Border.all(
          color: focusNode.hasFocus
              ? AppColors.orange
              : controller.text.isNotEmpty
                  ? AppColors.orange.withValues(alpha: 0.6)
                  : AppColors.divider,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        onChanged: onChanged,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: GoogleFonts.nunito(fontSize: 28, color: AppColors.navy),
        decoration: const InputDecoration(
          counterText: '',
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
      ),
    );
  }
}

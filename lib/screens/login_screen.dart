import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  int _role = 0; // 0=Parent 1=Therapist 2=Admin
  bool _obscure = true;
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  final _roles = [
    {'icon': '👨‍👩‍👧', 'label': 'Parent'},
    {'icon': '🩺', 'label': 'Therapist'},
    {'icon': '📋', 'label': 'Admin'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── Header ──
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.navy, Color(0xFF2D4080)],
                ),
                borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(28)),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(28, 20, 28, 40),
                  child: Column(
                    children: [
                      const Text('👋', style: TextStyle(fontSize: 52)),
                      const SizedBox(height: 12),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(children: [
                          TextSpan(
                            text: 'Welcome back to\n',
                            style: GoogleFonts.nunito(
                              fontSize: 24, color: Colors.white),
                          ),
                          TextSpan(
                            text: 'AutiCare',
                            style: GoogleFonts.nunito(
                              fontSize: 28, color: AppColors.orange),
                          ),
                        ]),
                      ),
                      const SizedBox(height: 6),
                      Text('Sign in to continue your journey',
                        style: GoogleFonts.nunito(
                          fontSize: 13, color: Colors.white60,
                          fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
            ),

            // ── Body ──
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Role selector
                  Row(
                    children: List.generate(_roles.length, (i) => Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _role = i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: EdgeInsets.only(right: i < 2 ? 8 : 0),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: _role == i
                                ? AppColors.orange.withValues(alpha: 0.08)
                                : Colors.transparent,
                            border: Border.all(
                              color: _role == i
                                  ? AppColors.orange : AppColors.divider,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            children: [
                              Text(_roles[i]['icon']!,
                                style: const TextStyle(fontSize: 20)),
                              const SizedBox(height: 4),
                              Text(_roles[i]['label']!,
                                style: GoogleFonts.nunito(
                                  fontSize: 11, fontWeight: FontWeight.w800,
                                  color: _role == i
                                      ? AppColors.orange : AppColors.t2)),
                            ],
                          ),
                        ),
                      ),
                    )),
                  ),
                  const SizedBox(height: 24),

                  // Email field
                  _FieldLabel('Email Address'),
                  TextField(
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: 'you@example.com',
                      prefixIcon: const Text('  📧  ',
                        style: TextStyle(fontSize: 18)),
                      prefixIconConstraints: const BoxConstraints(minWidth: 48),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Password field
                  _FieldLabel('Password'),
                  TextField(
                    controller: _passCtrl,
                    obscureText: _obscure,
                    decoration: InputDecoration(
                      hintText: '••••••••',
                      prefixIcon: const Text('  🔒  ',
                        style: TextStyle(fontSize: 18)),
                      prefixIconConstraints: const BoxConstraints(minWidth: 48),
                      suffixIcon: IconButton(
                        icon: Icon(_obscure
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                          color: AppColors.t3),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Forgot
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: Text('Forgot Password?',
                        style: GoogleFonts.nunito(
                          fontSize: 12, fontWeight: FontWeight.w800,
                          color: AppColors.orange)),
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Login button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (_) => const OtpScreen())),
                      child: const Text('LOGIN →'),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Divider
                  Row(children: [
                    const Expanded(child: Divider(color: AppColors.divider)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text('or continue with',
                        style: GoogleFonts.nunito(
                          fontSize: 11, fontWeight: FontWeight.w700,
                          color: AppColors.t3)),
                    ),
                    const Expanded(child: Divider(color: AppColors.divider)),
                  ]),
                  const SizedBox(height: 16),

                  // Social
                  Row(
                    children: [
                      _SocialBtn(label: 'G', onTap: () {}),
                      const SizedBox(width: 12),
                      _SocialBtn(label: '🍎', onTap: () {}),
                      const SizedBox(width: 12),
                      _SocialBtn(label: 'f', onTap: () {}),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Switch to register
                  Center(
                    child: RichText(
                      text: TextSpan(children: [
                        TextSpan(
                          text: "Don't have an account? ",
                          style: GoogleFonts.nunito(
                            fontSize: 13, fontWeight: FontWeight.w700,
                            color: AppColors.t2),
                        ),
                        WidgetSpan(
                          child: GestureDetector(
                            onTap: () {},
                            child: Text('Sign Up',
                              style: GoogleFonts.nunito(
                                fontSize: 13, fontWeight: FontWeight.w900,
                                color: AppColors.orange)),
                          ),
                        ),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(text,
      style: GoogleFonts.nunito(
        fontSize: 12, fontWeight: FontWeight.w800,
        color: AppColors.t1)),
  );
}

class _SocialBtn extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _SocialBtn({required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) => Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.divider, width: 2),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Text(label,
            style: GoogleFonts.nunito(
              fontSize: 18, fontWeight: FontWeight.w900,
              color: AppColors.t1)),
        ),
      ),
    ),
  );
}

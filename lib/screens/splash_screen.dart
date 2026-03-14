import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  final _pageCtrl = PageController();
  int _page = 0;
  late AnimationController _breatheCtrl;
  late Animation<double> _breathe;

  final _pages = [
    {
      'emoji': '🧒',
      'title': 'We help your child\ngrow with Charity\n& Compassion',
      'sub': 'Science-backed therapy activities designed by specialists.',
    },
    {
      'emoji': '🎮',
      'title': '200+ therapy\nactivities ready\nfor your child',
      'sub': 'Communication, Motor, Cognitive, Social & Sensory activities.',
    },
    {
      'emoji': '📈',
      'title': 'Track every\nmilestone &\ncelebrate growth',
      'sub': 'Detailed progress reports shared with your care team.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _breatheCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _breathe = Tween<double>(begin: 1.0, end: 1.06).animate(
      CurvedAnimation(parent: _breatheCtrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _breatheCtrl.dispose();
    _pageCtrl.dispose();
    super.dispose();
  }

  void _next() {
    if (_page < _pages.length - 1) {
      _pageCtrl.nextPage(
          duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    } else {
      _goLogin();
    }
  }

  void _goLogin() => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.navy, Color(0xFF2D4080), Color(0xFF1A5276)],
          ),
        ),
        child: Stack(
          children: [
            // Background circles
            Positioned(top: -80, right: -60,
              child: Container(width: 250, height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.04),
                ))),
            Positioned(bottom: 120, left: -50,
              child: Container(width: 180, height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.04),
                ))),

            SafeArea(
              child: Column(
                children: [
                  // Logo
                  Padding(
                    padding: const EdgeInsets.only(top: 24),
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Auti',
                            style: GoogleFonts.nunito(
                              fontSize: 32, color: AppColors.orange),
                          ),
                          TextSpan(
                            text: 'Care',
                            style: GoogleFonts.nunito(
                              fontSize: 32, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text('Therapy · Growth · Love',
                    style: GoogleFonts.nunito(
                      fontSize: 12, fontWeight: FontWeight.w700,
                      color: Colors.white54, letterSpacing: 1.5)),

                  // Page view
                  Expanded(
                    child: PageView.builder(
                      controller: _pageCtrl,
                      onPageChanged: (i) => setState(() => _page = i),
                      itemCount: _pages.length,
                      itemBuilder: (_, i) => _buildPage(_pages[i]),
                    ),
                  ),

                  // Dots
                  SmoothPageIndicator(
                    controller: _pageCtrl,
                    count: _pages.length,
                    effect: ExpandingDotsEffect(
                      activeDotColor: AppColors.orange,
                      dotColor: Colors.white24,
                      dotHeight: 8, dotWidth: 8,
                      expansionFactor: 3,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Buttons
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _next,
                            child: Text(
                              _page == _pages.length - 1
                                  ? 'Get Started Free →'
                                  : 'Next →'),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: _goLogin,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: BorderSide(color: Colors.white24),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50)),
                              padding: const EdgeInsets.symmetric(vertical: 15),
                            ),
                            child: Text('I already have an account',
                              style: GoogleFonts.nunito(
                                fontWeight: FontWeight.w800, fontSize: 15)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(Map<String, String> data) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Emoji ring with breathe animation
          AnimatedBuilder(
            animation: _breathe,
            builder: (_, __) => Transform.scale(
              scale: _breathe.value,
              child: Container(
                width: 160, height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.07),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.12), width: 2),
                ),
                child: Center(child: Text(data['emoji']!,
                  style: const TextStyle(fontSize: 80))),
              ),
            ),
          ),
          const SizedBox(height: 36),
          Text(data['title']!,
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              fontSize: 28, color: Colors.white, height: 1.3)),
          const SizedBox(height: 14),
          Text(data['sub']!,
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              fontSize: 15, color: Colors.white60,
              fontWeight: FontWeight.w600, height: 1.7)),
        ],
      ),
    );
  }
}

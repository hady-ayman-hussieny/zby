import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'activities_screen.dart';
import 'assessment_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _tab = 0;

  final _screens = const [
    HomeScreen(),
    ActivitiesScreen(),
    AssessmentScreen(),
    ProfileScreen(),
  ];

  final _navItems = const [
    {'icon': '🏠', 'label': 'Home'},
    {'icon': '🎮', 'label': 'Activities'},
    {'icon': '📋', 'label': 'Assessment'},
    {'icon': '👤', 'label': 'Profile'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _tab, children: _screens),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.divider)),
          boxShadow: [
            BoxShadow(
              color: Color(0x0F1A2744),
              blurRadius: 20, offset: Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: Row(
              children: List.generate(_navItems.length, (i) {
                final active = _tab == i;
                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      HapticFeedback.lightImpact();
                      setState(() => _tab = i);
                    },
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedScale(
                          scale: active ? 1.2 : 1.0,
                          duration: const Duration(milliseconds: 200),
                          child: Text(_navItems[i]['icon']!,
                            style: const TextStyle(fontSize: 22)),
                        ),
                        const SizedBox(height: 4),
                        Text(_navItems[i]['label']!,
                          style: TextStyle(
                            fontSize: 10, fontWeight: FontWeight.w800,
                            color: active ? AppColors.orange : AppColors.t3,
                          )),
                        if (active) ...[
                          const SizedBox(height: 4),
                          Container(
                            width: 4, height: 4,
                            decoration: const BoxDecoration(
                              color: AppColors.orange,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

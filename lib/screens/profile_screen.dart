import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'splash_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notifs = true;
  bool _darkMode = false;

  final _badges = [
    {'icon': '🌟', 'name': 'First Step', 'earned': true},
    {'icon': '🔥', 'name': '5-Day Streak', 'earned': true},
    {'icon': '🗣️', 'name': 'Communicator', 'earned': true},
    {'icon': '💪', 'name': 'Persistent', 'earned': true},
    {'icon': '🏅', 'name': '30-Day Star', 'earned': false},
    {'icon': '🎓', 'name': 'All Skills', 'earned': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.pink, AppColors.purple],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(32)),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(22, 20, 22, 48),
                  child: Column(
                    children: [
                      Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: Colors.white.withValues(alpha: 0.3),
                              width: 3),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withValues(alpha: 0.15),
                                blurRadius: 20)
                          ],
                        ),
                        child: const Center(
                            child: Text('👩', style: TextStyle(fontSize: 46))),
                      ),
                      const SizedBox(height: 12),
                      Text('Sara Ahmed',
                          style: GoogleFonts.nunito(
                              fontSize: 22, color: Colors.white)),
                      const SizedBox(height: 4),
                      Text('Parent · Cairo, Egypt',
                          style: GoogleFonts.nunito(
                              fontSize: 13,
                              color: Colors.white70,
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 0),
                // Stats grid (overlapping header)
                Transform.translate(
                  offset: const Offset(0, -24),
                  child: _buildStatsGrid(),
                ),

                // Achievements
                _SectionHeader('Achievements', 'All 12'),
                const SizedBox(height: 12),
                SizedBox(
                  height: 90,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _badges.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (_, i) => _BadgeItem(badge: _badges[i]),
                  ),
                ),
                const SizedBox(height: 24),

                // Settings
                _SectionHeader('Settings', ''),
                const SizedBox(height: 12),
                _SettingsCard(children: [
                  _SettingsItem(
                      icon: '👤',
                      color: const Color(0xFFFFF3E0),
                      label: 'Edit Profile',
                      sub: 'Name, photo, language',
                      onTap: () {}),
                  _SettingsItem(
                      icon: '🔔',
                      color: const Color(0xFFF0FDF4),
                      label: 'Notifications',
                      sub: 'Daily reminders',
                      trailing: Switch.adaptive(
                        value: _notifs,
                        activeTrackColor: AppColors.orange,
                        onChanged: (v) => setState(() => _notifs = v),
                      )),
                  _SettingsItem(
                      icon: '🌙',
                      color: const Color(0xFFEDE9FE),
                      label: 'Dark Mode',
                      sub: 'App appearance',
                      trailing: Switch.adaptive(
                        value: _darkMode,
                        activeTrackColor: AppColors.orange,
                        onChanged: (v) => setState(() => _darkMode = v),
                      )),
                  _SettingsItem(
                      icon: '🔒',
                      color: const Color(0xFFFCE7F3),
                      label: 'Privacy & Security',
                      sub: 'Data & password',
                      onTap: () {}),
                  _SettingsItem(
                      icon: '🩺',
                      color: const Color(0xFFE0F2FE),
                      label: 'Care Team',
                      sub: 'Manage therapists',
                      onTap: () {},
                      isLast: true),
                ]),
                const SizedBox(height: 12),
                _SettingsCard(children: [
                  _SettingsItem(
                      icon: '❓',
                      color: AppColors.bg,
                      label: 'Help & Support',
                      onTap: () {}),
                  _SettingsItem(
                      icon: '🚪',
                      color: const Color(0xFFFEF2F2),
                      label: 'Log Out',
                      labelColor: AppColors.red,
                      isLast: true,
                      onTap: () => Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const SplashScreen()),
                            (_) => false,
                          )),
                ]),
                const SizedBox(height: 80),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    final stats = [
      {'icon': '🧒', 'val': '1', 'label': 'Children'},
      {'icon': '🎯', 'val': '14', 'label': 'Activities'},
      {'icon': '🔥', 'val': '5', 'label': 'Day Streak'},
      {'icon': '🏆', 'val': '12', 'label': 'Badges'},
    ];
    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 10,
      children: stats
          .map((s) => Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                        color: AppColors.navy.withValues(alpha: 0.08),
                        blurRadius: 12,
                        offset: const Offset(0, 3))
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(s['icon']!, style: const TextStyle(fontSize: 24)),
                    const SizedBox(height: 4),
                    Text(s['val']!,
                        style: GoogleFonts.nunito(
                            fontSize: 18, color: AppColors.t1)),
                    Text(s['label']!,
                        style: GoogleFonts.nunito(
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            color: AppColors.t3)),
                  ],
                ),
              ))
          .toList(),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title, action;
  const _SectionHeader(this.title, this.action);
  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: GoogleFonts.nunito(fontSize: 17, color: AppColors.t1)),
          if (action.isNotEmpty)
            Text(action,
                style: GoogleFonts.nunito(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: AppColors.orange)),
        ],
      );
}

class _BadgeItem extends StatelessWidget {
  final Map<String, dynamic> badge;
  const _BadgeItem({required this.badge});
  @override
  Widget build(BuildContext context) {
    final earned = badge['earned'] as bool;
    return SizedBox(
      width: 72,
      child: Column(
        children: [
          ColorFiltered(
            colorFilter: earned
                ? const ColorFilter.mode(Colors.transparent, BlendMode.multiply)
                : const ColorFilter.matrix([
                    0.2126,
                    0.7152,
                    0.0722,
                    0,
                    0,
                    0.2126,
                    0.7152,
                    0.0722,
                    0,
                    0,
                    0.2126,
                    0.7152,
                    0.0722,
                    0,
                    0,
                    0,
                    0,
                    0,
                    0.5,
                    0,
                  ]),
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: earned
                    ? AppColors.orange.withValues(alpha: 0.1)
                    : AppColors.bg,
                shape: BoxShape.circle,
                border: Border.all(
                  color: earned ? AppColors.orange : AppColors.divider,
                  width: 2.5,
                ),
              ),
              child: Center(
                child: Text(badge['icon'] as String,
                    style: const TextStyle(fontSize: 28)),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(badge['name'] as String,
              textAlign: TextAlign.center,
              style: GoogleFonts.nunito(
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  color: earned ? AppColors.t2 : AppColors.t3),
              maxLines: 2),
        ],
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;
  const _SettingsCard({required this.children});
  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: AppColors.navy.withValues(alpha: 0.07),
                blurRadius: 14,
                offset: const Offset(0, 3))
          ],
        ),
        child: Column(children: children),
      );
}

class _SettingsItem extends StatelessWidget {
  final String icon, label;
  final String? sub;
  final Color color;
  final Color? labelColor;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool isLast;

  const _SettingsItem({
    required this.icon,
    required this.label,
    required this.color,
    this.sub,
    this.labelColor,
    this.trailing,
    this.onTap,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            border: isLast
                ? null
                : const Border(bottom: BorderSide(color: Color(0xFFF4F7FB))),
          ),
          child: Row(children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                  color: color, borderRadius: BorderRadius.circular(12)),
              child: Center(
                  child: Text(icon, style: const TextStyle(fontSize: 18))),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: GoogleFonts.nunito(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: labelColor ?? AppColors.t1)),
                  if (sub != null) ...[
                    const SizedBox(height: 2),
                    Text(sub!,
                        style: GoogleFonts.nunito(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.t3)),
                  ],
                ],
              ),
            ),
            trailing ??
                (onTap != null
                    ? Text('›',
                        style: TextStyle(
                            fontSize: 20, color: labelColor ?? AppColors.t3))
                    : const SizedBox.shrink()),
          ]),
        ),
      );
}

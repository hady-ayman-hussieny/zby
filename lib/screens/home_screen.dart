import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        slivers: [
          // ── Header ──
          SliverToBoxAdapter(child: _buildHeader()),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 20, 18, 20),
            sliver: SliverList(delegate: SliverChildListDelegate([
              _buildQuickStats(),
              const SizedBox(height: 20),
              _buildSectionHeader('Today\'s Activities', 'See All →', () {}),
              const SizedBox(height: 12),
              _buildActivitiesRow(),
              const SizedBox(height: 20),
              _buildSectionHeader('Skills Overview', '', null),
              const SizedBox(height: 12),
              _buildProgressCard(),
              const SizedBox(height: 20),
              _buildSectionHeader('Your Therapist', '', null),
              const SizedBox(height: 12),
              _buildTherapistCard(),
              const SizedBox(height: 100),
            ])),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.navy, Color(0xFF2D4080)],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 32),
          child: Column(
            children: [
              // Top row
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Good Morning,',
                          style: GoogleFonts.nunito(
                            fontSize: 13, fontWeight: FontWeight.w700,
                            color: Colors.white60)),
                        Text('Sara Ahmed 👋',
                          style: GoogleFonts.nunito(
                            fontSize: 22, color: Colors.white)),
                      ],
                    ),
                  ),
                  Container(
                    width: 38, height: 38,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                        child: Text('🔔', style: TextStyle(fontSize: 18))),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                          colors: [AppColors.orange, AppColors.orangeDark]),
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: Colors.white.withValues(alpha: 0.2), width: 2),
                    ),
                    child: const Center(
                        child: Text('👩', style: TextStyle(fontSize: 22))),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              // Hero card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                ),
                child: Row(
                  children: [
                    const Text('🧒', style: TextStyle(fontSize: 48)),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Omar',
                            style: GoogleFonts.nunito(
                              fontSize: 18, color: Colors.white)),
                          Container(
                            margin: const EdgeInsets.only(top: 4),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Text('ASD Level 2 · Age 4',
                              style: GoogleFonts.nunito(
                                fontSize: 11, fontWeight: FontWeight.w700,
                                color: Colors.white60)),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        _HeroStat('🔥5', 'Streak'),
                        const SizedBox(height: 8),
                        _HeroStat('78%', 'Goal'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickStats() {
    return Row(
      children: [
        _QuickStatPill('🏆', '12', 'Achievements'),
        const SizedBox(width: 10),
        _QuickStatPill('📈', '68%', 'Progress'),
        const SizedBox(width: 10),
        _QuickStatPill('⏱️', '4.2h', 'This Week'),
      ],
    );
  }

  Widget _buildActivitiesRow() {
    final activities = [
      {'icon':'🗣️','name':'Mirror Talk','dur':'15 min','pct':1.0,'color':0xFF667EEA,'status':'✓ Done','sColor':0xFF22C55E},
      {'icon':'🧩','name':'Shape Sort','dur':'20 min','pct':0.6,'color':0xFFF5A623,'status':'60% done','sColor':0xFFF5A623},
      {'icon':'🎨','name':'Finger Paint','dur':'25 min','pct':0.0,'color':0xFFF472B6,'status':'Not started','sColor':0xFF8A98B0},
      {'icon':'👋','name':'Gestures','dur':'10 min','pct':0.0,'color':0xFF4ECDC4,'status':'Not started','sColor':0xFF8A98B0},
    ];

    return SizedBox(
      height: 160,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: activities.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, i) {
          final a = activities[i];
          return Container(
            width: 148,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(
                color: AppColors.navy.withValues(alpha: 0.08),
                blurRadius: 16, offset: const Offset(0, 4))],
              border: Border(
                top: BorderSide(color: Color(a['color'] as int), width: 3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(a['icon'] as String,
                  style: const TextStyle(fontSize: 32)),
                const SizedBox(height: 6),
                Text(a['name'] as String,
                  style: GoogleFonts.nunito(
                    fontSize: 14, color: AppColors.t1)),
                Text(a['dur'] as String,
                  style: GoogleFonts.nunito(
                    fontSize: 11, fontWeight: FontWeight.w700,
                    color: AppColors.t3)),
                const Spacer(),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: a['pct'] as double,
                    backgroundColor: AppColors.bg,
                    color: Color(a['color'] as int),
                    minHeight: 4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(a['status'] as String,
                  style: GoogleFonts.nunito(
                    fontSize: 10, fontWeight: FontWeight.w800,
                    color: Color(a['sColor'] as int))),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgressCard() {
    final skills = [
      {'label': '🗣️ Comms',  'pct': 0.65, 'color': AppColors.orange},
      {'label': '🤸 Motor',   'pct': 0.45, 'color': AppColors.teal},
      {'label': '🧩 Cognitive','pct': 0.75, 'color': AppColors.purple},
      {'label': '👋 Social',  'pct': 0.58, 'color': AppColors.pink},
    ];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(
          color: AppColors.navy.withValues(alpha: 0.07),
          blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Overall Progress',
            style: GoogleFonts.nunito(fontSize: 16, color: AppColors.t1)),
          const SizedBox(height: 14),
          ...skills.map((s) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                SizedBox(
                  width: 90,
                  child: Text(s['label'] as String,
                    style: GoogleFonts.nunito(
                      fontSize: 12, fontWeight: FontWeight.w700,
                      color: AppColors.t2)),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      value: s['pct'] as double,
                      backgroundColor: AppColors.bg,
                      color: s['color'] as Color,
                      minHeight: 6,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text('${((s['pct'] as double) * 100).round()}%',
                  style: GoogleFonts.nunito(
                    fontSize: 11, fontWeight: FontWeight.w800,
                    color: AppColors.t3)),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildTherapistCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.teal, AppColors.sky],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Center(
                child: Text('👨‍⚕️', style: TextStyle(fontSize: 26))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Dr. Ahmed Mustafa',
                  style: GoogleFonts.nunito(
                    fontSize: 15, color: Colors.white)),
                Text('ABA Specialist',
                  style: GoogleFonts.nunito(
                    fontSize: 11, color: Colors.white70,
                    fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Row(children: [
                  Container(
                    width: 6, height: 6,
                    decoration: const BoxDecoration(
                      color: Color(0xFF4ADE80), shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 4),
                  Text('Online Now',
                    style: GoogleFonts.nunito(
                      fontSize: 10, color: Colors.white,
                      fontWeight: FontWeight.w800)),
                ]),
              ],
            ),
          ),
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Center(
                child: Text('💬', style: TextStyle(fontSize: 18))),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String action, VoidCallback? onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
          style: GoogleFonts.nunito(fontSize: 17, color: AppColors.t1)),
        if (action.isNotEmpty)
          GestureDetector(
            onTap: onTap,
            child: Text(action,
              style: GoogleFonts.nunito(
                fontSize: 12, fontWeight: FontWeight.w800,
                color: AppColors.orange)),
          ),
      ],
    );
  }
}

class _HeroStat extends StatelessWidget {
  final String value, label;
  const _HeroStat(this.value, this.label);
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(value,
        style: GoogleFonts.nunito(fontSize: 18, color: AppColors.orange)),
      Text(label,
        style: GoogleFonts.nunito(
          fontSize: 10, color: Colors.white54, fontWeight: FontWeight.w700)),
    ],
  );
}

class _QuickStatPill extends StatelessWidget {
  final String icon, value, label;
  const _QuickStatPill(this.icon, this.value, this.label);
  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(
          color: AppColors.navy.withValues(alpha: 0.07),
          blurRadius: 12, offset: const Offset(0, 3))],
      ),
      child: Column(children: [
        Text(icon, style: const TextStyle(fontSize: 22)),
        const SizedBox(height: 4),
        Text(value,
          style: GoogleFonts.nunito(fontSize: 18, color: AppColors.t1)),
        Text(label,
          style: GoogleFonts.nunito(
            fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.t3)),
      ]),
    ),
  );
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class ActivitiesScreen extends StatefulWidget {
  const ActivitiesScreen({super.key});
  @override
  State<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  int _catIndex = 0;

  final _cats = ['✨ All', '🗣️ Comms', '🧩 Cognitive', '🤸 Motor', '🌟 Sensory', '👋 Social', '📚 Learning'];

  final _activities = [
    {'icon':'🪞','name':'Mirror Talk','cat':'Communication','diff':'Easy','diffColor':0xFF22C55E,'dur':'15 min','pct':1.0,'rating':'4.8','bg1':0xFFE0F2FE,'bg2':0xFFBAE6FD,'status':'done'},
    {'icon':'📸','name':'Picture Naming','cat':'Communication','diff':'Easy','diffColor':0xFF22C55E,'dur':'20 min','pct':0.6,'rating':'4.7','bg1':0xFFFEF3C7,'bg2':0xFFFDE68A,'status':'cont'},
    {'icon':'👋','name':'Gesture Imitation','cat':'Communication','diff':'Medium','diffColor':0xFFD97706,'dur':'10 min','pct':0.0,'rating':'4.9','bg1':0xFFF0FDF4,'bg2':0xFFDCFCE7,'status':'start'},
    {'icon':'🔷','name':'Shape Sorting','cat':'Cognitive','diff':'Easy','diffColor':0xFF22C55E,'dur':'20 min','pct':0.8,'rating':'4.6','bg1':0xFFFCE7F3,'bg2':0xFFFBCFE8,'status':'cont'},
    {'icon':'🃏','name':'Memory Match','cat':'Cognitive','diff':'Medium','diffColor':0xFFD97706,'dur':'25 min','pct':0.0,'rating':'4.8','bg1':0xFFEDE9FE,'bg2':0xFFDDD6FE,'status':'start'},
    {'icon':'🎨','name':'Finger Painting','cat':'Sensory','diff':'Easy','diffColor':0xFF22C55E,'dur':'25 min','pct':0.0,'rating':'4.5','bg1':0xFFFDF4FF,'bg2':0xFFFAE8FF,'status':'start'},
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
                  colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(22, 16, 22, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Activities 🎮',
                        style: GoogleFonts.nunito(
                          fontSize: 26, color: Colors.white)),
                      const SizedBox(height: 4),
                      Text('200+ therapist-designed activities',
                        style: GoogleFonts.nunito(
                          fontSize: 13, color: Colors.white70,
                          fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Category chips
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _cats.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (_, i) => GestureDetector(
                      onTap: () => setState(() => _catIndex = i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 9),
                        decoration: BoxDecoration(
                          color: _catIndex == i ? AppColors.navy : Colors.white,
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(
                            color: _catIndex == i
                                ? AppColors.navy : AppColors.divider,
                            width: 1.5,
                          ),
                        ),
                        child: Text(_cats[i],
                          style: GoogleFonts.nunito(
                            fontSize: 12, fontWeight: FontWeight.w800,
                            color: _catIndex == i
                                ? Colors.white : AppColors.t2)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Featured card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Text('🪞', style: TextStyle(fontSize: 44)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('⭐ Featured This Week',
                              style: GoogleFonts.nunito(
                                fontSize: 10, fontWeight: FontWeight.w800,
                                color: Colors.white70,
                                letterSpacing: 0.5)),
                            const SizedBox(height: 4),
                            Text('Mirror Talk',
                              style: GoogleFonts.nunito(
                                fontSize: 16, color: Colors.white)),
                            const SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: const Color(0xFF667EEA),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                minimumSize: Size.zero,
                                textStyle: GoogleFonts.nunito(
                                    fontSize: 11, fontWeight: FontWeight.w900),
                              ),
                              child: const Text('Start Now →'),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Text('4.9★',
                            style: GoogleFonts.nunito(
                              fontSize: 18, color: Colors.white)),
                          Text('Top Rated',
                            style: GoogleFonts.nunito(
                              fontSize: 10, color: Colors.white60,
                              fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Activities list
                Text('🗣️ Communication',
                  style: GoogleFonts.nunito(
                    fontSize: 17, color: AppColors.t1)),
                const SizedBox(height: 12),
                ..._activities.map((a) => _ActivityCard(activity: a)),
                const SizedBox(height: 80),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  final Map<String, dynamic> activity;
  const _ActivityCard({required this.activity});

  @override
  Widget build(BuildContext context) {
    final status = activity['status'] as String;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(
          color: AppColors.navy.withValues(alpha: 0.07),
          blurRadius: 14, offset: const Offset(0, 3))],
      ),
      child: Row(
        children: [
          // Thumb
          Container(
            width: 88, height: 100,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(activity['bg1'] as int),
                  Color(activity['bg2'] as int),
                ],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(20)),
            ),
            child: Center(
              child: Text(activity['icon'] as String,
                style: const TextStyle(fontSize: 38)),
            ),
          ),
          // Info
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(activity['cat'] as String,
                    style: GoogleFonts.nunito(
                      fontSize: 10, fontWeight: FontWeight.w800,
                      letterSpacing: 0.8, color: AppColors.t3)),
                  const SizedBox(height: 3),
                  Text(activity['name'] as String,
                    style: GoogleFonts.nunito(
                      fontSize: 16, color: AppColors.t1)),
                  const SizedBox(height: 6),
                  Row(children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Color(activity['diffColor'] as int)
                            .withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Text(activity['diff'] as String,
                        style: GoogleFonts.nunito(
                          fontSize: 10, fontWeight: FontWeight.w800,
                          color: Color(activity['diffColor'] as int))),
                    ),
                    const SizedBox(width: 8),
                    Text('⏱ ${activity['dur']}',
                      style: GoogleFonts.nunito(
                        fontSize: 11, fontWeight: FontWeight.w700,
                        color: AppColors.t3)),
                    const SizedBox(width: 8),
                    Text('★ ${activity['rating']}',
                      style: GoogleFonts.nunito(
                        fontSize: 11, fontWeight: FontWeight.w700,
                        color: AppColors.t3)),
                  ]),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: LinearProgressIndicator(
                      value: activity['pct'] as double,
                      backgroundColor: AppColors.bg,
                      color: status == 'done'
                          ? AppColors.green
                          : status == 'cont'
                              ? AppColors.orange
                              : AppColors.purple,
                      minHeight: 4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        status == 'done'
                            ? '✓ Completed'
                            : status == 'cont'
                                ? '${((activity['pct'] as double) * 100).round()}%'
                                : 'New',
                        style: GoogleFonts.nunito(
                          fontSize: 11, fontWeight: FontWeight.w800,
                          color: status == 'done'
                              ? AppColors.green
                              : status == 'cont'
                                  ? AppColors.orange
                                  : AppColors.t3),
                      ),
                      _ActionBtn(status: status),
                    ],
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

class _ActionBtn extends StatelessWidget {
  final String status;
  const _ActionBtn({required this.status});
  @override
  Widget build(BuildContext context) {
    if (status == 'done') {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: const Color(0xFFF0FDF4),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: const Color(0xFF86EFAC)),
        ),
        child: Text('✓ Done',
          style: GoogleFonts.nunito(
            fontSize: 11, fontWeight: FontWeight.w800,
            color: AppColors.green)),
      );
    }
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor:
            status == 'cont' ? const Color(0xFFFFF3E0) : AppColors.orange,
        foregroundColor:
            status == 'cont' ? AppColors.orangeDark : Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        minimumSize: Size.zero,
        elevation: 0,
        textStyle: GoogleFonts.nunito(
            fontSize: 11, fontWeight: FontWeight.w800),
      ),
      child: Text(status == 'cont' ? 'Continue' : 'Start'),
    );
  }
}

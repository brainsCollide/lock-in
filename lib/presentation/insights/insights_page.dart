import 'package:flutter/material.dart';
import 'widgets/insight_card.dart';
import 'widgets/insight_metric_tile.dart';
import 'widgets/insight_section_title.dart';
import '../navigation/app_bottom_nav.dart';
import '../daily_check_in/daily_check_in_page.dart';

class InsightsPage extends StatefulWidget {
  const InsightsPage({super.key});

  @override
  State<InsightsPage> createState() => _InsightsPageState();
}

class _InsightsPageState extends State<InsightsPage> {
  int _currentIndex = 2; // Insights tab

  @override
  Widget build(BuildContext context) {
    // MOCK DATA (nanti dari state / provider)
    final avgEnergy = 'Medium';
    final avgEffort = '72%';
    final consistency = '4 / 7 days';

    return Scaffold(
      appBar: AppBar(title: const Text('Insights'), centerTitle: true),

      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          /// QUICK METRICS
          const InsightSectionTitle(title: 'This Week'),

          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              InsightMetricTile(label: 'Avg Energy', value: avgEnergy),
              InsightMetricTile(label: 'Avg Effort', value: avgEffort),
              InsightMetricTile(label: 'Consistency', value: consistency),
              const InsightMetricTile(label: 'Mood Trend', value: '↗ Positive'),
            ],
          ),

          const SizedBox(height: 32),

          /// REFLECTION
          const InsightSectionTitle(title: 'Reflection'),

          const InsightCard(
            title: 'Energy vs Effort',
            description:
                'You tend to give higher effort on days with moderate energy.\nConsistency matters more than intensity.',
          ),

          const SizedBox(height: 16),

          const InsightCard(
            title: 'Mood Pattern',
            description:
                'Your mood improves when sessions last more than 20 minutes.\nShort sessions still count.',
          ),
        ],
      ),

      /// ✅ BOTTOM NAV DI SINI
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: _onNavTapped,
      ),
    );
  }

  void _onNavTapped(int index) {
    if (index == _currentIndex) return;

    setState(() => _currentIndex = index);

    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const DailyCheckInPage()),
        );
        break;

      case 1:
        // HistoryPage (nanti)
        break;

      case 2:
        // Already on Insights
        break;
    }
  }
}

import 'package:flutter/material.dart';

// models & utils
import '../../data/models/daily_checkin.dart';
import '../../core/utils/lock_in_calculator.dart';

// pages
import '../lock_in_indicator/lock_in_indicator_page.dart';
import '../insights/insights_page.dart';

// widgets
import 'widgets/energy_selector.dart';
import 'widgets/effort_slider.dart';
import 'widgets/time_spent_selector.dart';
import 'widgets/mood_selector.dart';
import '../shared/widgets/primary_button.dart';
import '../navigation/app_bottom_nav.dart';

class DailyCheckInPage extends StatefulWidget {
  const DailyCheckInPage({super.key});

  @override
  State<DailyCheckInPage> createState() => _DailyCheckInPageState();
}

class _DailyCheckInPageState extends State<DailyCheckInPage> {
  int energy = 1;
  double effort = 65;
  int timeSpent = 1;
  int mood = 2;

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daily Check-In'), centerTitle: true),

      body: Padding(
        // ⬇️ kasih ruang biar konten ga ketiban button
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
        child: ListView(
          children: [
            EnergySelector(
              selected: energy,
              onChanged: (v) => setState(() => energy = v),
            ),
            const SizedBox(height: 24),

            EffortSlider(
              value: effort,
              onChanged: (v) => setState(() => effort = v),
            ),
            const SizedBox(height: 24),

            TimeSpentSelector(
              selected: timeSpent,
              onChanged: (v) => setState(() => timeSpent = v),
            ),
            const SizedBox(height: 24),

            MoodSelector(
              selected: mood,
              onChanged: (v) => setState(() => mood = v),
            ),
          ],
        ),
      ),

      /// 🔥 FIXED LOG BUTTON
      bottomSheet: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 12,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: PrimaryButton(
            label: 'Log Today',
            onPressed: _submitDailyCheckIn,
          ),
        ),
      ),

      /// ✅ GLOBAL BOTTOM NAV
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
      case 1:
        break;

      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const InsightsPage()),
        );
        break;
    }
  }

  void _submitDailyCheckIn() {
    final data = DailyCheckIn(
      energy: energy,
      effort: effort,
      timeSpent: timeSpent,
      mood: mood,
    );

    final lockInScore = calculateLockInScore(data);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LockInIndicatorPage(lockInValue: lockInScore),
      ),
    );
  }
}

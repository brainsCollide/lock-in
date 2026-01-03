import 'package:flutter/material.dart';
import 'widgets/lock_in_progress.dart';
import 'widgets/lock_in_status_card.dart';

class LockInIndicatorPage extends StatelessWidget {
  final double lockInValue;

  const LockInIndicatorPage({super.key, required this.lockInValue});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lock-In Level'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 16),

          /// PROGRESS
          Center(child: LockInProgress(value: lockInValue)),

          const SizedBox(height: 32),

          /// STATUS
          LockInStatusCard(
            title: _statusTitle(lockInValue),
            description: _statusDescription(lockInValue),
          ),

          const SizedBox(height: 16),

          LockInStatusCard(
            title: 'Reflection',
            description: _reflectionMessage(lockInValue),
          ),
        ],
      ),
    );
  }

  String _statusTitle(double v) {
    if (v >= 0.8) return 'Locked In';
    if (v >= 0.6) return 'Steady Flow';
    if (v >= 0.4) return 'Trying';
    return 'Disconnected';
  }

  String _reflectionMessage(double v) {
    if (v >= 0.8) {
      return 'You’re in a great rhythm today.\nTry to repeat the same pattern tomorrow.';
    }
    if (v >= 0.6) {
      return 'You were consistent, not perfect.\nOne small tweak can level this up.';
    }
    if (v >= 0.4) {
      return 'You showed up despite resistance.\nThat effort still matters.';
    }
    return 'Today felt heavy or scattered.\nTomorrow, just start small.';
  }

  String _statusDescription(double v) {
    if (v >= 0.8) {
      return 'You were focused and intentional.\nThis is a strong lock-in day.';
    }
    if (v >= 0.6) {
      return 'You stayed consistent today.\nYour effort and energy were aligned.';
    }
    if (v >= 0.4) {
      return 'You showed up, even if not fully.\nThat still matters.';
    }
    return 'Today felt scattered.\nAwareness is the first step back in.';
  }
}

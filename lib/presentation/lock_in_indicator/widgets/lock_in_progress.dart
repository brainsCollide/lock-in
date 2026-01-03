import 'package:flutter/material.dart';
import 'progress_ring.dart';

class LockInProgress extends StatelessWidget {
  final double value;

  const LockInProgress({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, v, _) {
        return SizedBox(
          width: 180,
          height: 180,
          child: Stack(
            alignment: Alignment.center,
            children: [
              /// Glow
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueAccent.withOpacity(0.35),
                      blurRadius: 30,
                      spreadRadius: 6,
                    ),
                  ],
                ),
              ),

              /// Modern Progress Ring
              GradientCircularProgress(progress: v),

              /// Center Content
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${(v * 100).toInt()}%',
                    style: const TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Lock-In',
                    style: TextStyle(color: Colors.white70, letterSpacing: 1),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

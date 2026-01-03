import 'dart:math';
import 'package:flutter/material.dart';
import '../daily_check_in/daily_check_in_page.dart';

class StartUpPage extends StatefulWidget {
  const StartUpPage({super.key});

  @override
  State<StartUpPage> createState() => _StartUpPageState();
}

class _StartUpPageState extends State<StartUpPage>
    with SingleTickerProviderStateMixin {
  bool _textVisible = false;
  bool _gradientToggle = false;
  bool _buttonPressed = false;

  late AnimationController _waveController;

  @override
  void initState() {
    super.initState();

    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    // Text fade + slide animation delay
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        _textVisible = true;
      });
    });

    // Looping gradient animation
    Future.delayed(Duration.zero, _animateGradient);
  }

  void _animateGradient() async {
    while (mounted) {
      await Future.delayed(const Duration(seconds: 3));
      setState(() {
        _gradientToggle = !_gradientToggle;
      });
    }
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(seconds: 3),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: _gradientToggle
                ? [Color(0xFF0B1220), Color(0xFF0E1624)]
                : [Color(0xFF0E1624), Color(0xFF0B1220)],
          ),
        ),
        child: Stack(
          children: [
            // Animated neon waves
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _waveController,
                builder: (_, __) =>
                    CustomPaint(painter: _WavePainter(_waveController.value)),
              ),
            ),

            // Main content
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(height: 40),

                    /// TEXT SECTION
                    AnimatedOpacity(
                      opacity: _textVisible ? 1.0 : 0.0,
                      duration: const Duration(seconds: 1),
                      child: AnimatedSlide(
                        duration: const Duration(milliseconds: 800),
                        offset: _textVisible
                            ? Offset.zero
                            : const Offset(0, 0.3),
                        child: Column(
                          children: const [
                            Text(
                              'Lock in.\nStay consistent.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    blurRadius: 12,
                                    color: Colors.blueAccent,
                                    offset: Offset(0, 0),
                                  ),
                                ],
                                height: 1.2,
                              ),
                            ),
                            SizedBox(height: 16),
                            Text(
                              'Not about doing more.\nAbout understanding how you stay in.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white70,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    /// BUTTON
                    Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: GestureDetector(
                        onTapDown: (_) => setState(() => _buttonPressed = true),
                        onTapUp: (_) => setState(() => _buttonPressed = false),
                        onTapCancel: () =>
                            setState(() => _buttonPressed = false),
                        child: AnimatedScale(
                          scale: _buttonPressed ? 0.95 : 1.0,
                          duration: const Duration(milliseconds: 100),
                          child: AnimatedContainer(
                            duration: const Duration(seconds: 1),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.blueAccent.withOpacity(
                                    _buttonPressed ? 0.3 : 0.6,
                                  ),
                                  blurRadius: _buttonPressed ? 8 : 16,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF3B82F6),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const DailyCheckInPage(),
                                    ),
                                  );
                                },
                                child: const Text(
                                  'Start Lock In',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Custom Painter for Animated Waves
class _WavePainter extends CustomPainter {
  final double progress;

  _WavePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    final colors = [
      Colors.blueAccent.withOpacity(0.3),
      Colors.cyanAccent.withOpacity(0.25),
    ];

    for (int i = 0; i < colors.length; i++) {
      paint.color = colors[i];
      final path = Path();

      double waveHeight = 30 + i * 10;
      double yOffset = size.height * 0.5 + i * 20;

      path.moveTo(0, size.height);
      for (double x = 0; x <= size.width; x++) {
        double y =
            sin((2 * pi / size.width) * x + progress * 2 * pi + i) *
                waveHeight +
            yOffset;
        path.lineTo(x, y);
      }
      path.lineTo(size.width, size.height);
      path.close();

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) => true;
}

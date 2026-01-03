import 'package:flutter/material.dart';

class EffortSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const EffortSlider({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 32, bottom: 32, left: 16, right: 16),
      decoration: BoxDecoration(
        color: Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Effort Given',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          Text(
            '${value.toInt()}%',
            style: const TextStyle(color: Colors.white70),
          ),
          Slider(
            value: value,
            min: 0,
            max: 100,
            divisions: 10,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class TimeSpentSelector extends StatelessWidget {
  final int selected;
  final Function(int) onChanged;

  const TimeSpentSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final options = ['<10 min', '10–30 min', '>30 min'];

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
            'Time Spent',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: List.generate(options.length, (index) {
              final isActive = selected == index;
              return ChoiceChip(
                label: Text(options[index]),
                selected: isActive,
                onSelected: (_) => onChanged(index),
                selectedColor: const Color(0xFF1E3A8A),
                backgroundColor: const Color(0xFF111827),
                labelStyle: TextStyle(
                  color: isActive ? Colors.white : Colors.white70,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

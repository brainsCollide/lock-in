import 'package:flutter/material.dart';

class MoodSelector extends StatelessWidget {
  final int selected;
  final Function(int) onChanged;

  const MoodSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final moods = ['😞', '😐', '🙂', '😄'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Mood After',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(moods.length, (index) {
            final isActive = selected == index;
            return GestureDetector(
              onTap: () => onChanged(index),
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: isActive
                      ? const Color(0xFF1E3A8A)
                      : const Color(0xFF111827),
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: Text(moods[index], style: const TextStyle(fontSize: 24)),
              ),
            );
          }),
        ),
      ],
    );
  }
}

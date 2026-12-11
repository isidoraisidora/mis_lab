import 'package:flutter/material.dart';

import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  const ExamDetailScreen({super.key, required this.exam});

  final Exam exam;

  String _monthName(int month) {
    const months = [
      'јануари',
      'февруари',
      'март',
      'април',
      'мај',
      'јуни',
      'јули',
      'август',
      'септември',
      'октомври',
      'ноември',
      'декември',
    ];
    return months[month - 1];
  }

  String _formatDate(DateTime date) {
    final time =
        '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    return '${date.day} ${_monthName(date.month)} ${date.year}, $time';
  }

  String _remainingTime() {
    final difference = exam.dateTime.difference(DateTime.now());
    if (difference.isNegative) {
      return '0 дена, 0 часа';
    }
    final days = difference.inDays;
    final hours = difference.inHours.remainder(24);
    return '$days дена, $hours часа';
  }

  @override
  Widget build(BuildContext context) {
    final isPast = exam.dateTime.isBefore(DateTime.now());
    final accent = isPast ? const Color(0xFF8FA5B3) : const Color(0xFF4F97C7);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Детали за испит',
          style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          color: const Color(0xFFF8FCFF),
          elevation: 1.5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.school_outlined, color: accent, size: 30),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        exam.subjectName,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              color: accent,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 32),
                _DetailRow(
                  icon: Icons.calendar_today,
                  label: 'Датум и време',
                  value: _formatDate(exam.dateTime),
                ),
                const SizedBox(height: 18),
                _DetailRow(
                  icon: Icons.location_on_outlined,
                  label: 'Простории',
                  value: exam.rooms.join(', '),
                ),
                const SizedBox(height: 18),
                _DetailRow(
                  icon: isPast
                      ? Icons.check_circle_outline
                      : Icons.timer_outlined,
                  label: isPast ? 'Статус' : 'Преостанува време',
                  value: isPast ? 'Испитот е поминат' : _remainingTime(),
                  highlight: !isPast,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final color = highlight
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).colorScheme.onSurface;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.grey.shade700,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: color,
                  fontWeight: highlight ? FontWeight.bold : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

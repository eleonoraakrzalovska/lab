import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../utils/date_formatter.dart';
import 'exam_info_row.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;
    final Color accent = isPast ? Colors.grey.shade600 : Colors.indigo;

    return Card(
      color: isPast ? Colors.grey.shade200 : Colors.indigo.shade50,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.subjectName,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isPast ? Colors.grey.shade700 : Colors.black87,
                ),
              ),
              const SizedBox(height: 6),
              ExamInfoRow(
                icon: Icons.calendar_today,
                text: formatDate(exam.dateTime),
                color: accent,
              ),
              ExamInfoRow(
                icon: Icons.access_time,
                text: formatTime(exam.dateTime),
                color: accent,
              ),
              ExamInfoRow(
                icon: Icons.meeting_room,
                text: exam.rooms.join(', '),
                color: accent,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

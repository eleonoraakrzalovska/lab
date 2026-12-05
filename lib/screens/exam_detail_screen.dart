import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../utils/date_formatter.dart';
import '../widgets/exam_info_row.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;
    final Color accent = isPast ? Colors.grey.shade600 : Colors.indigo;

    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subjectName),
        backgroundColor: accent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ExamInfoRow(
                      icon: Icons.book,
                      text: 'Предмет: ${exam.subjectName}',
                      color: accent,
                    ),
                    ExamInfoRow(
                      icon: Icons.calendar_today,
                      text: 'Датум: ${formatDate(exam.dateTime)}',
                      color: accent,
                    ),
                    ExamInfoRow(
                      icon: Icons.access_time,
                      text: 'Време: ${formatTime(exam.dateTime)}',
                      color: accent,
                    ),
                    ExamInfoRow(
                      icon: Icons.meeting_room,
                      text: 'Простории: ${exam.rooms.join(', ')}',
                      color: accent,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: isPast ? Colors.grey.shade200 : Colors.indigo.shade50,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      isPast
                          ? 'Испитот е поминат пред:'
                          : 'Преостанато време до испитот:',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      formatDaysHours(exam.timeRemaining),
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: accent,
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

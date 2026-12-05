import 'package:material_ui/material_ui.dart';

import 'data/exams_data.dart';
import 'screens/exam_list_screen.dart';

const String studentIndex = '233202';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: ExamListScreen(
        studentIndex: studentIndex,
        exams: examsData,
      ),
    );
  }
}

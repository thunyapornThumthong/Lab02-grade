
import 'package:flutter/material.dart';
import '67116004_L2_grade.dart';

void main() {
  runApp(const GradeApp());
}

class GradeApp extends StatelessWidget {
  const GradeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GradePage(),
    );
  }
}

class GradePage extends StatelessWidget {
  const GradePage({super.key});

  final List<Student> students = const [
    Student(name: 'Pawarit', nickname: 'Pai', score: 40),
    Student(name: 'Somchai Jaidee', nickname: 'Chai', score: 79.9),
    Student(name: 'Ms.GPT very smart heart xdxdxdxdxdxdxdxdxdxdxdxd lnwzaaaaaaaaa ', score: 95.5),
    Student(name: 'Ms.Gemini', score: 105),
  ];

  @override
  Widget build(BuildContext context) {
    final avg = average(students);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab L2 · 67116004'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Average: ${avg.toStringAsFixed(1)} · ${gradeFor(avg)}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) {
                  if (box.maxWidth > 600) {
                    return Row(
                      children: students
                          .map(
                            (student) => Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: ResultCard(student: student),
                              ),
                            ),
                          )
                          .toList(),
                    );
                  }

                  return Column(
                    children: students
                        .map(
                          (student) => Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8,
                              ),
                              child: ResultCard(student: student),
                            ),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              child: Text(student.grade),
            ),
            const SizedBox(width: 16),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.displayName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('Score: ${student.score}'),
                Text('Grade: ${student.grade}'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

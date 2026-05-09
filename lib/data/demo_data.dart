import '../models/subject.dart';
import '../models/study_task.dart';

final demoSubjects = <Subject>[
  const Subject(
    id: 'calculus',
    name: 'Calculus',
    difficulty: 4,
    examDate: '2026-05-14',
    progress: 62,
    targetGrade: 88,
  ),
  const Subject(
    id: 'data-structures',
    name: 'Data Structures',
    difficulty: 5,
    examDate: '2026-05-22',
    progress: 48,
    targetGrade: 90,
  ),
  const Subject(
    id: 'microeconomics',
    name: 'Microeconomics',
    difficulty: 3,
    examDate: '2026-05-29',
    progress: 74,
    targetGrade: 85,
  ),
];

final demoTasks = <StudyTask>[
  const StudyTask(
    id: '1',
    title: 'Revise weak chapters',
    subject: 'Data Structures',
    minutes: 90,
    priority: 'High',
    done: false,
  ),
  const StudyTask(
    id: '2',
    title: 'Solve 20 practice problems',
    subject: 'Calculus',
    minutes: 60,
    priority: 'High',
    done: false,
  ),
  const StudyTask(
    id: '3',
    title: 'Summarize lecture notes',
    subject: 'Microeconomics',
    minutes: 45,
    priority: 'Medium',
    done: true,
  ),
];

import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../models/study_task.dart';
import '../models/subject.dart';
import '../theme/app_theme.dart';
import 'analytics_screen.dart';
import 'focus_screen.dart';
import 'home_screen.dart';
import 'planner_screen.dart';
import 'subjects_screen.dart';
import 'subscription_screen.dart';

class MainShell extends StatefulWidget {
  final VoidCallback onLogout;

  const MainShell({
    super.key,
    required this.onLogout,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  bool _premium = false;
  late List<Subject> _subjects;
  late List<StudyTask> _tasks;

  @override
  void initState() {
    super.initState();
    _subjects = List.of(demoSubjects);
    _tasks = List.of(demoTasks);
  }

  int get avgProgress {
    if (_subjects.isEmpty) return 0;
    final total = _subjects.fold<int>(0, (sum, item) => sum + item.progress);
    return (total / _subjects.length).round();
  }

  int get predictedGrade {
    if (_subjects.isEmpty) return 0;
    final total = _subjects.fold<int>(0, (sum, item) => sum + item.predictedGrade);
    return (total / _subjects.length).round();
  }

  int get completedTasks => _tasks.where((task) => task.done).length;

  int get totalMinutes => _tasks.fold<int>(0, (sum, item) => sum + item.minutes);

  void toggleTask(String id) {
    setState(() {
      _tasks = _tasks
          .map(
            (task) => task.id == id ? task.copyWith(done: !task.done) : task,
          )
          .toList();
    });
  }

  void addTask(StudyTask task) {
    setState(() {
      _tasks = [task, ..._tasks];
    });
  }

  void deleteTask(String id) {
    setState(() {
      _tasks = _tasks.where((task) => task.id != id).toList();
    });
  }

  void addSubject(Subject subject) {
    setState(() {
      _subjects = [subject, ..._subjects];
    });
  }

  void updateSubject(Subject subject) {
    setState(() {
      _subjects = _subjects
          .map((item) => item.id == subject.id ? subject : item)
          .toList();
    });
  }

  void deleteSubject(String id) {
    setState(() {
      _subjects = _subjects.where((subject) => subject.id != id).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        onLogout: widget.onLogout,
        subjects: _subjects,
        tasks: _tasks,
        avgProgress: avgProgress,
        predictedGrade: predictedGrade,
        completedTasks: completedTasks,
        totalMinutes: totalMinutes,
        premium: _premium,
        onGoPremium: () => setState(() => _index = 5),
        onToggleTask: toggleTask,
      ),
      PlannerScreen(
        subjects: _subjects,
        tasks: _tasks,
        onAddTask: addTask,
        onToggleTask: toggleTask,
        onDeleteTask: deleteTask,
      ),
      SubjectsScreen(
        subjects: _subjects,
        onAddSubject: addSubject,
        onUpdateSubject: updateSubject,
        onDeleteSubject: deleteSubject,
      ),
      AnalyticsScreen(
        subjects: _subjects,
        predictedGrade: predictedGrade,
        premium: _premium,
        onGoPremium: () => setState(() => _index = 5),
      ),
      FocusScreen(tasks: _tasks),
      SubscriptionScreen(
        premium: _premium,
        onTogglePremium: () => setState(() => _premium = !_premium),
      ),
    ];

    return Scaffold(
      body: screens[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        indicatorColor: AppColors.purpleSoft,
        backgroundColor: Colors.white,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.calendar_month_outlined), selectedIcon: Icon(Icons.calendar_month), label: 'Plan'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Subjects'),
          NavigationDestination(icon: Icon(Icons.bar_chart_outlined), selectedIcon: Icon(Icons.bar_chart), label: 'Stats'),
          NavigationDestination(icon: Icon(Icons.timer_outlined), selectedIcon: Icon(Icons.timer), label: 'Focus'),
          NavigationDestination(icon: Icon(Icons.workspace_premium_outlined), selectedIcon: Icon(Icons.workspace_premium), label: 'Premium'),
        ],
      ),
    );
  }
}

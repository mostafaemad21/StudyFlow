import 'dart:async';

import 'package:flutter/material.dart';

import '../models/study_task.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_header.dart';
import '../widgets/task_card.dart';

class FocusScreen extends StatefulWidget {
  final List<StudyTask> tasks;

  const FocusScreen({
    super.key,
    required this.tasks,
  });

  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> {
  int _seconds = 25 * 60;
  Timer? _timer;
  bool _running = false;

  void _toggle() {
    if (_running) {
      _timer?.cancel();
      setState(() => _running = false);
      return;
    }

    setState(() => _running = true);

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_seconds <= 1) {
        _timer?.cancel();
        setState(() {
          _seconds = 25 * 60;
          _running = false;
        });
        return;
      }

      setState(() => _seconds--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final minutes = (_seconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_seconds % 60).toString().padLeft(2, '0');
    final activeTasks = widget.tasks.where((task) => !task.done).take(3).toList();

    return Scaffold(
      body: Column(
        children: [
          const GradientHeader(
            title: 'Focus Mode',
            subtitle: 'Remove distractions and finish one clean study session.',
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: const Color(0xFFFFEDD5)),
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.local_fire_department, color: AppColors.orange, size: 46),
                      const SizedBox(height: 12),
                      const Text(
                        'Deep Focus',
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$minutes:$seconds',
                        style: const TextStyle(
                          color: AppColors.orange,
                          fontSize: 56,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const Text(
                        'Pick one task and finish a 25-minute focused session.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.muted,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          onPressed: _toggle,
                          icon: const Icon(Icons.timer_outlined),
                          label: Text(
                            _running ? 'Pause session' : 'Start 25 min',
                            style: const TextStyle(fontWeight: FontWeight.w900),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 22, bottom: 12),
                  child: Text(
                    'Best task to focus on',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                ...activeTasks.map(
                  (task) => TaskCard(
                    task: task,
                    onTap: () {},
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

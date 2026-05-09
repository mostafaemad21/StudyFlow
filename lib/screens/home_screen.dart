import 'package:flutter/material.dart';

import '../models/study_task.dart';
import '../models/subject.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_header.dart';
import '../widgets/metric_card.dart';
import '../widgets/subject_card.dart';
import '../widgets/task_card.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onLogout;
  final List<Subject> subjects;
  final List<StudyTask> tasks;
  final int avgProgress;
  final int predictedGrade;
  final int completedTasks;
  final int totalMinutes;
  final bool premium;
  final VoidCallback onGoPremium;
  final ValueChanged<String> onToggleTask;

  const HomeScreen({
    super.key,
    required this.onLogout,
    required this.subjects,
    required this.tasks,
    required this.avgProgress,
    required this.predictedGrade,
    required this.completedTasks,
    required this.totalMinutes,
    required this.premium,
    required this.onGoPremium,
    required this.onToggleTask,
  });

  @override
  Widget build(BuildContext context) {
    final riskySubjects = List<Subject>.from(subjects)
      ..sort((a, b) => a.progress.compareTo(b.progress));

    return Scaffold(
      body: Column(
        children: [
          GradientHeader(
            title: 'Your academic cockpit',
            subtitle: 'Plan smarter, predict grades, and keep momentum.',
            trailing: IconButton(
              onPressed: onLogout,
              icon: const Icon(Icons.logout, color: Colors.white),
              style: IconButton.styleFrom(
                backgroundColor: Colors.white.withOpacity(0.14),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Expected grade',
                              style: TextStyle(
                                color: AppColors.purpleSoft,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            Text(
                              '$predictedGrade%',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 44,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const Text(
                              'Based on progress, difficulty and workload.',
                              style: TextStyle(
                                color: AppColors.purpleSoft,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.16),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Icon(Icons.trending_up, color: Colors.white, size: 34),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    MetricCard(
                      icon: Icons.track_changes,
                      label: 'Progress',
                      value: '$avgProgress%',
                      iconColor: AppColors.primary,
                    ),
                    const SizedBox(width: 10),
                    MetricCard(
                      icon: Icons.timer_outlined,
                      label: 'Study time',
                      value: '${totalMinutes}m',
                      iconColor: Colors.blue,
                    ),
                    const SizedBox(width: 10),
                    MetricCard(
                      icon: Icons.check_circle_outline,
                      label: 'Done',
                      value: '$completedTasks/${tasks.length}',
                      iconColor: AppColors.green,
                    ),
                  ],
                ),
                if (!premium) ...[
                  const SizedBox(height: 16),
                  InkWell(
                    onTap: onGoPremium,
                    borderRadius: BorderRadius.circular(22),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: const Color(0xFFFDE68A)),
                      ),
                      child: const Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Unlock smart academic insights',
                                  style: TextStyle(
                                    color: Color(0xFF78350F),
                                    fontWeight: FontWeight.w900,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Advanced analytics, adaptive rescheduling and prediction details.',
                                  style: TextStyle(color: Color(0xFF92400E)),
                                ),
                              ],
                            ),
                          ),
                          Icon(Icons.workspace_premium, color: AppColors.amber, size: 30),
                        ],
                      ),
                    ),
                  ),
                ],
                const _SectionTitle('Today’s adaptive plan'),
                ...tasks.take(4).map(
                      (task) => TaskCard(
                        task: task,
                        onTap: () => onToggleTask(task.id),
                      ),
                    ),
                const _SectionTitle('Subjects at risk'),
                ...riskySubjects.take(2).map(
                      (subject) => SubjectCard(
                        subject: subject,
                        compact: true,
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

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 22, bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.text,
          fontSize: 18,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

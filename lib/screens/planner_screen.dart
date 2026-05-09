import 'package:flutter/material.dart';

import '../models/study_task.dart';
import '../models/subject.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_header.dart';
import '../widgets/task_card.dart';

class PlannerScreen extends StatefulWidget {
  final List<Subject> subjects;
  final List<StudyTask> tasks;
  final ValueChanged<StudyTask> onAddTask;
  final ValueChanged<String> onToggleTask;
  final ValueChanged<String> onDeleteTask;

  const PlannerScreen({
    super.key,
    required this.subjects,
    required this.tasks,
    required this.onAddTask,
    required this.onToggleTask,
    required this.onDeleteTask,
  });

  @override
  State<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends State<PlannerScreen> {
  final _titleController = TextEditingController();
  final _minutesController = TextEditingController(text: '45');

  void _submit() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    final task = StudyTask(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      subject:
          widget.subjects.isEmpty ? 'General' : widget.subjects.first.name,
      minutes: int.tryParse(_minutesController.text) ?? 45,
      priority: 'High',
      done: false,
    );

    widget.onAddTask(task);
    _titleController.clear();
    _minutesController.text = '45';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const GradientHeader(
            title: 'Adaptive Planner',
            subtitle:
                'Create tasks and let StudyFlow organize your academic workload.',
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                const _SectionTitle('Add study task'),

                /// 🔥 Add Task Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFFEEF2FF)),
                  ),
                  child: Column(
                    children: [
                      TextField(
                        controller: _titleController,
                        decoration:
                            _input('Example: Solve past exam questions'),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _minutesController,
                        keyboardType: TextInputType.number,
                        decoration: _input('Minutes'),
                      ),
                      const SizedBox(height: 12),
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
                          onPressed: _submit,
                          icon: const Icon(Icons.add),
                          label: const Text(
                            'Add to plan',
                            style: TextStyle(fontWeight: FontWeight.w900),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const _SectionTitle('Active plan'),

                /// 🔥 Empty State (BONUS)
                if (widget.tasks.isEmpty) ...[
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: const Color(0xFFEEF2FF)),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.lightbulb_outline,
                            size: 50, color: AppColors.primary),
                        SizedBox(height: 12),
                        Text(
                          "No tasks yet",
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          "Start by adding your first study task and build momentum.",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.muted),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                /// 🔥 Tasks List
                ...widget.tasks.map(
                  (task) => Row(
                    children: [
                      Expanded(
                        child: TaskCard(
                          task: task,
                          onTap: () => widget.onToggleTask(task.id),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: () =>
                            widget.onDeleteTask(task.id),
                        icon: const Icon(Icons.delete_outline,
                            color: AppColors.red),
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFFFEF2F2),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _input(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: AppColors.background,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.border),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 6, bottom: 12),
      child: Text(
        '',
        style: TextStyle(
          color: AppColors.text,
          fontSize: 18,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

import '../models/study_task.dart';
import '../theme/app_theme.dart';

class TaskCard extends StatelessWidget {
  final StudyTask task;
  final VoidCallback onTap;

  const TaskCard({
    super.key,
    required this.task,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: task.done ? const Color(0xFFF0FDF4) : AppColors.card,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFEEF2FF)),
        ),
        child: Row(
          children: [
            Container(
              width: 27,
              height: 27,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: task.done ? AppColors.green : Colors.transparent,
                border: Border.all(
                  color: task.done ? AppColors.green : const Color(0xFFCBD5E1),
                  width: 2,
                ),
              ),
              child: task.done
                  ? const Icon(Icons.check, color: Colors.white, size: 15)
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      color: task.done ? AppColors.muted : AppColors.text,
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                      decoration: task.done ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${task.subject} · ${task.minutes} min · ${task.priority}',
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

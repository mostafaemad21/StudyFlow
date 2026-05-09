import 'package:flutter/material.dart';

import '../models/subject.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_header.dart';
import '../widgets/subject_card.dart';

class SubjectsScreen extends StatefulWidget {
  final List<Subject> subjects;
  final ValueChanged<Subject> onAddSubject;
  final ValueChanged<Subject> onUpdateSubject;
  final ValueChanged<String> onDeleteSubject;

  const SubjectsScreen({
    super.key,
    required this.subjects,
    required this.onAddSubject,
    required this.onUpdateSubject,
    required this.onDeleteSubject,
  });

  @override
  State<SubjectsScreen> createState() => _SubjectsScreenState();
}

class _SubjectsScreenState extends State<SubjectsScreen> {
  final _nameController = TextEditingController();
  final _examDateController = TextEditingController(text: '2026-06-01');

  void _submit() {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    widget.onAddSubject(
      Subject(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        difficulty: 3,
        examDate: _examDateController.text.trim(),
        progress: 20,
        targetGrade: 85,
      ),
    );

    _nameController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const GradientHeader(
            title: 'Subjects',
            subtitle: 'Add subjects, exams, difficulty and academic progress.',
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                const _SectionTitle('Add subject'),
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
                        controller: _nameController,
                        decoration: _input('Subject name'),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _examDateController,
                        decoration: _input('Exam date: YYYY-MM-DD'),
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
                          icon: const Icon(Icons.menu_book),
                          label: const Text(
                            'Add subject',
                            style: TextStyle(fontWeight: FontWeight.w900),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const _SectionTitle('Your subjects'),
                ...widget.subjects.map(
                  (subject) => Column(
                    children: [
                      SubjectCard(subject: subject),
                      Row(
                        children: [
                          FilledButton.tonal(
                            onPressed: () => widget.onUpdateSubject(
                              subject.copyWith(
                                progress: (subject.progress + 10).clamp(0, 100),
                              ),
                            ),
                            child: const Text(
                              '+10% progress',
                              style: TextStyle(fontWeight: FontWeight.w900),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed: () => widget.onDeleteSubject(subject.id),
                            icon: const Icon(Icons.delete_outline, color: AppColors.red),
                            style: IconButton.styleFrom(
                              backgroundColor: const Color(0xFFFEF2F2),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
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
    return Padding(
      padding: const EdgeInsets.only(top: 6, bottom: 12),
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

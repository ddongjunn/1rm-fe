import 'package:flutter/material.dart';

class ExerciseDropdown extends StatelessWidget {
  final List<String> exercises;
  final String selectedExercise;
  final void Function(String?) onChanged;

  const ExerciseDropdown({
    super.key,
    required this.exercises,
    required this.selectedExercise,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: selectedExercise.isNotEmpty ? selectedExercise : null,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      hint: const Text('운동 종류 선택'),
      isExpanded: true,
      items: exercises.map((exercise) {
        return DropdownMenuItem<String>(
          value: exercise,
          child: Text(exercise),
        );
      }).toList(),
      onChanged: onChanged,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return '운동 종류를 선택해주세요';
        }
        return null;
      },
    );
  }
}

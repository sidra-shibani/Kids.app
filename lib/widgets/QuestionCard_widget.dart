import 'package:flutter/material.dart';
import 'package:kids_app/const/colors.dart';
import 'package:kids_app/model/exam_model.dart';

class QuestionCard extends StatelessWidget {
  final Question question;
  final int selectedOption;
  final ValueChanged<int> onOptionSelected;

  const QuestionCard({
    super.key,
    required this.question,
    required this.selectedOption,
    required this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: lightBlue,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              question.questionText,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Column(
              children: question.options.map((option) {
                return RadioListTile<int>(
                  title: Text(option.optionText),
                  value: option.id,
                  groupValue: selectedOption,
                  onChanged: (value) {
                    if (value != null) {
                      onOptionSelected(value);
                    }
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

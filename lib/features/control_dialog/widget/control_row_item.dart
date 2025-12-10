import 'package:flutter/material.dart';

class ControlRow extends StatelessWidget {
  final String label;
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final VoidCallback onApply;

  const ControlRow({
    required this.label,
    required this.titleController,
    required this.descriptionController,
    required this.onApply,
  });

  @override
  Widget build(BuildContext context) {
    const fieldHeight = 40.0;

    InputDecoration _input(String hint) => InputDecoration(
      hintText: hint,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      border: const OutlineInputBorder(),
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(label),
        const SizedBox(width: 6),
        Expanded(
          flex: 3,
          child: SizedBox(
            height: fieldHeight,
            child: TextField(
              controller: titleController,
              decoration: _input('Title'),
            ),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          flex: 4,
          child: SizedBox(
            height: fieldHeight,
            child: TextField(
              controller: descriptionController,
              decoration: _input('Description'),
              maxLines: 1,
            ),
          ),
        ),
        const SizedBox(width: 6),
        SizedBox(
          height: fieldHeight,
          child: ElevatedButton(onPressed: onApply, child: const Text('Apply')),
        ),
      ],
    );
  }
}

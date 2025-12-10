import 'package:flutter/material.dart';

class DialogScreen extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onClose;
  final VoidCallback onOpenNext;
  final EdgeInsetsGeometry? padding;
  final Widget? extraContent;

  const DialogScreen({
    super.key,
    required this.title,
    required this.description,
    required this.onClose,
    required this.onOpenNext,
    this.padding,
    this.extraContent,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 24),
        padding: padding ?? const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              blurRadius: 12,
              color: Colors.grey.withValues(alpha: 0.1),
              spreadRadius: 1,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(description, style: Theme.of(context).textTheme.bodyMedium),
            if (extraContent != null) ...[
              const SizedBox(height: 12),
              extraContent!,
            ],
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: onClose, child: const Text('Close')),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: onOpenNext,
                  child: const Text('Open next'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

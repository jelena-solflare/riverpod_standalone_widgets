import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:riverpod_standalone_widgets/features/control_dialog/widget/control_row_item.dart';

import 'package:riverpod_standalone_widgets/features/dialog_a/riverpod/dialog_a_notifier.dart';
import 'package:riverpod_standalone_widgets/features/dialog_b/riverpod/dialog_b_notifier.dart';
import 'package:riverpod_standalone_widgets/features/dialog_c/riverpod/dialog_c_notifier.dart';

class ControlDialog extends ConsumerStatefulWidget {
  final double topMargin;

  const ControlDialog({super.key, required this.topMargin});

  @override
  ConsumerState<ControlDialog> createState() => _ControlDialogState();
}

class _ControlDialogState extends ConsumerState<ControlDialog> {
  late final TextEditingController _aTitleCtrl;
  late final TextEditingController _aDescCtrl;
  late final TextEditingController _bTitleCtrl;
  late final TextEditingController _bDescCtrl;
  late final TextEditingController _cTitleCtrl;
  late final TextEditingController _cDescCtrl;

  @override
  void initState() {
    super.initState();

    _aTitleCtrl = TextEditingController();
    _aDescCtrl = TextEditingController();
    _bTitleCtrl = TextEditingController();
    _bDescCtrl = TextEditingController();
    _cTitleCtrl = TextEditingController();
    _cDescCtrl = TextEditingController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final a = ref.read(dialogAProvider);
      final b = ref.read(dialogBProvider);
      final c = ref.read(dialogCProvider);

      _aTitleCtrl.text = a.title;
      _aDescCtrl.text = a.description;

      _bTitleCtrl.text = b.title;
      _bDescCtrl.text = b.description;

      _cTitleCtrl.text = c.title;
      _cDescCtrl.text = c.description;

      setState(() {});
    });
  }

  @override
  void dispose() {
    _aTitleCtrl.dispose();
    _aDescCtrl.dispose();
    _bTitleCtrl.dispose();
    _bDescCtrl.dispose();
    _cTitleCtrl.dispose();
    _cDescCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: EdgeInsets.only(top: widget.topMargin, left: 12, right: 12),
        child: Material(
          color: Colors.white,
          elevation: 6,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Control dialog', style: theme.textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(
                  'Update titles and descriptions of the dialogs below.',
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 8),

                // Row for Dialog A
                ControlRow(
                  label: 'A',
                  titleController: _aTitleCtrl,
                  descriptionController: _aDescCtrl,
                  onApply: () {
                    ref
                        .read(dialogAProvider.notifier)
                        .updateContent(
                          title: _aTitleCtrl.text,
                          description: _aDescCtrl.text,
                        );
                  },
                ),

                const SizedBox(height: 6),

                // Row for Dialog B
                ControlRow(
                  label: 'B',
                  titleController: _bTitleCtrl,
                  descriptionController: _bDescCtrl,
                  onApply: () {
                    ref
                        .read(dialogBProvider.notifier)
                        .updateContent(
                          title: _bTitleCtrl.text,
                          description: _bDescCtrl.text,
                        );
                  },
                ),

                const SizedBox(height: 6),

                // Row for Dialog C
                ControlRow(
                  label: 'C',
                  titleController: _cTitleCtrl,
                  descriptionController: _cDescCtrl,
                  onApply: () {
                    ref
                        .read(dialogCProvider.notifier)
                        .updateContent(
                          title: _cTitleCtrl.text,
                          description: _cDescCtrl.text,
                        );
                  },
                ),

                const SizedBox(height: 4),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Close'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

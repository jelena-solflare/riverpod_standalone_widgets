import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_standalone_widgets/features/dialog_a/riverpod/dialog_a_notifier.dart';
import 'package:riverpod_standalone_widgets/features/dialog_b/widget/dialog_b_screen.dart';

import 'package:riverpod_standalone_widgets/services/navigation_service/navigation_service.dart';
import 'package:riverpod_standalone_widgets/shared/ui/consts.dart';
import 'package:riverpod_standalone_widgets/shared/ui/dialog/dialog_screen.dart';

class DialogA extends ConsumerWidget {
  final double bottomMargin;

  const DialogA({super.key, required this.bottomMargin});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dialogAProvider);

    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: bottomMargin,
          left: 0,
          right: 0,
          top: 32,
        ),
        child: DialogScreen(
          title: state.title,
          description: state.description,
          onClose: () {
            Navigator.of(context).pop();
          },
          onOpenNext: () {
            NavigationService().displayDialog(
              DialogB(bottomMargin: bottomMargin + dialogHeight),
            );
          },
        ),
      ),
    );
  }
}

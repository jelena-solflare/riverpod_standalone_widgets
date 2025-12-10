import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_standalone_widgets/features/control_dialog/widget/control_dialog_screen.dart';
import 'package:riverpod_standalone_widgets/features/dialog_c/riverpod/dialog_c_notifier.dart';

import 'package:riverpod_standalone_widgets/shared/ui/dialog/dialog_screen.dart';
import 'package:riverpod_standalone_widgets/services/navigation_service/navigation_service.dart';
import 'package:riverpod_standalone_widgets/shared/ui/consts.dart';

class DialogC extends ConsumerWidget {
  final double bottomMargin;

  const DialogC({super.key, required this.bottomMargin});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dialogCProvider);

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
            NavigationService().displayDialog(ControlDialog(topMargin: 20));
            // );
          },
        ),
      ),
    );
  }
}

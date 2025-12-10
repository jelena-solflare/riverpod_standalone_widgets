import 'package:riverpod/riverpod.dart';
import 'dialog_a_state.dart';

class DialogANotifier extends Notifier<DialogAState> {
  @override
  DialogAState build() {
    return DialogAState.initial();
  }

  void updateContent({String? title, String? description}) {
    state = state.copyWith(
      title: title ?? state.title,
      description: description ?? state.description,
    );
  }
}

final dialogAProvider =
    NotifierProvider.autoDispose<DialogANotifier, DialogAState>(
      DialogANotifier.new,
    );

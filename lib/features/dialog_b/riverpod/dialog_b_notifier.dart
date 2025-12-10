import 'package:riverpod/riverpod.dart';
import 'dialog_b_state.dart';

class DialogBNotifier extends Notifier<DialogBState> {
  @override
  DialogBState build() {
    return DialogBState.initial();
  }

  void updateContent({String? title, String? description}) {
    state = state.copyWith(
      title: title ?? state.title,
      description: description ?? state.description,
    );
  }
}

final dialogBProvider =
    NotifierProvider.autoDispose<DialogBNotifier, DialogBState>(
      DialogBNotifier.new,
    );

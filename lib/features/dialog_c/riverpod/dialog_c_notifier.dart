import 'package:riverpod/riverpod.dart';
import 'dialog_c_state.dart';

class DialogCNotifier extends Notifier<DialogCState> {
  @override
  DialogCState build() {
    return DialogCState.initial();
  }

  void updateContent({String? title, String? description}) {
    state = state.copyWith(
      title: title ?? state.title,
      description: description ?? state.description,
    );
  }
}

final dialogCProvider =
    NotifierProvider.autoDispose<DialogCNotifier, DialogCState>(
      DialogCNotifier.new,
    );

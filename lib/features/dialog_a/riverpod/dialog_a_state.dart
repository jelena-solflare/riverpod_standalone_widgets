// lib/features/dialog_a/state/dialog_a_state.dart

class DialogAState {
  final String title;
  final String description;

  const DialogAState({required this.title, required this.description});

  factory DialogAState.initial() {
    return const DialogAState(
      title: 'Dialog A',
      description: 'This is the first dialog in the sequence.',
    );
  }

  DialogAState copyWith({
    String? title,
    String? description,
    int? openCount,
    int? nextClickedCount,
  }) {
    return DialogAState(
      title: title ?? this.title,
      description: description ?? this.description,
    );
  }
}

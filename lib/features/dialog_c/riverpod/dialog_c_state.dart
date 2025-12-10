class DialogCState {
  final String title;
  final String description;

  const DialogCState({required this.title, required this.description});

  factory DialogCState.initial() {
    return const DialogCState(
      title: 'Dialog C',
      description: 'This is the third dialog in the sequence.',
    );
  }

  DialogCState copyWith({
    String? title,
    String? description,
    int? openCount,
    int? nextClickedCount,
  }) {
    return DialogCState(
      title: title ?? this.title,
      description: description ?? this.description,
    );
  }
}

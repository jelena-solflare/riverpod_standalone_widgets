class DialogBState {
  final String title;
  final String description;

  const DialogBState({required this.title, required this.description});

  factory DialogBState.initial() {
    return const DialogBState(
      title: 'Dialog B',
      description: 'This is the second dialog in the sequence.',
    );
  }

  DialogBState copyWith({
    String? title,
    String? description,
    int? openCount,
    int? nextClickedCount,
  }) {
    return DialogBState(
      title: title ?? this.title,
      description: description ?? this.description,
    );
  }
}

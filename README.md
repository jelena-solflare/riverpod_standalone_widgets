# Riverpod Standalone Dialog Showcase

This project demonstrates how to build **standalone UI dialog modules** using Riverpod Notifiers and `NotifierProvider.autoDispose`.  
Each dialog controls its own state, opens as a custom animated route, and resets automatically when closed.

Video demonstration:

[![Riverpod Standalone Dialog Showcase](https://img.youtube.com/vi/axvg1VkiLog/hqdefault.jpg)](https://www.youtube.com/shorts/axvg1VkiLog)


##  ✅ Key Points

- No memory leaks: All dialog providers use NotifierProvider.autoDispose, ensuring that state is automatically destroyed when the listening UI disappears. Closing a dialog fully disposes its provider; reopening it restores a fresh initial() state.

- Global ProviderScope: A single ProviderScope placed above MaterialApp makes all providers globally accessible throughout the app, including dialogs and the control panel.

- Consumer + ref for global state control: Even though each dialog is an isolated Riverpod module, the Control Dialog (a ConsumerStatefulWidget) can modify their state using ref.read(globalProvider.notifier). Any change is instantly reflected in the UI of the dialogs.

- Modular architecture: Dialog A, B, and C are self-contained feature modules — each with its own state, notifier, provider, and UI — making the system clean, scalable, and easy to extend.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_standalone_widgets/features/dialog_a/widget/dialog_a_screen.dart';
import 'package:riverpod_standalone_widgets/services/navigation_service/navigation_service.dart';

void main() {
  runApp(const ShowcaseApp());
}

class ShowcaseApp extends StatelessWidget {
  const ShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    final navService = NavigationService();

    return ProviderScope(
      child: MaterialApp(
        title: 'Riverpod Dialog Showcase',
        navigatorKey: navService.navigatorKey,
        onGenerateRoute: navService.onGenerateRoute,
        home: const MainScreen(),
      ),
    );
  }
}

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Main screen')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            NavigationService().displayDialog(const DialogA(bottomMargin: 0));
          },
          child: const Text('Open first dialog'),
        ),
      ),
    );
  }
}

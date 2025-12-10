import 'package:flutter/material.dart';
import 'package:riverpod_standalone_widgets/shared/ui/dialog/dialog_route.dart';

class NavigationService {
  NavigationService._internal();

  static final NavigationService _instance = NavigationService._internal();

  factory NavigationService() => _instance;

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Future<T?> displayDialog<T>(Widget child) {
    final routeName = child.runtimeType.toString();
    return navigatorKey.currentState!.pushNamed<T>(routeName, arguments: child);
  }

  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments;

    if (args is Widget) {
      return DialogRoute2(
        builder: (_) => args,
        settings: RouteSettings(name: settings.name),
      );
    }

    return null;
  }
}

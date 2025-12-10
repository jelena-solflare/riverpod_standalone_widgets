import 'package:flutter/material.dart';

class DialogRoute2<T> extends PageRouteBuilder<T> {
  final WidgetBuilder builder;

  DialogRoute2({required this.builder, RouteSettings? settings})
    : super(
        settings: settings,
        opaque: false,
        barrierDismissible: true,
        barrierColor: Colors.black.withOpacity(0.1),
        pageBuilder: (context, animation, secondaryAnimation) {
          return builder(context);
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final offsetTween = Tween<Offset>(
            begin: const Offset(0, 0.2),
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeOutCubic));

          final fadeTween = Tween<double>(begin: 0, end: 1);

          return FadeTransition(
            opacity: animation.drive(fadeTween),
            child: SlideTransition(
              position: animation.drive(offsetTween),
              child: child,
            ),
          );
        },
      );
}

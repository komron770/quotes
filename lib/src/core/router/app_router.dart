import 'package:flutter/material.dart';
import 'package:quotes_project/src/feature/details/screens/details_screen.dart';
import 'package:quotes_project/src/feature/main/screens/main_screen.dart';

class AppRouter {
  static const String main = '/main';
  static const String detail = '/detail';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case main:
        return MaterialPageRoute(builder: (_) => const MainScreen());
      case detail:
        final quote = Map<String, dynamic>.from(settings.arguments as Map);
        return MaterialPageRoute(
          builder: (_) => QuoteDetailScreen(quote: quote),
        );
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Page not found'))),
        );
    }
  }
}

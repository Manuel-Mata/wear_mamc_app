import 'package:flutter/material.dart';
import 'package:wear_app/config/config.dart';
import 'package:wear_app/features/movies/movies.dart';
import 'package:wear_app/shared/widgets/widgets.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      darkTheme: AppTheme.dark,
      home: PagesScaffold(
        titleIcon: Icons.home,
        title: 'Inicio',
        titleColor: Colors.red,
        body: SafeScroll(
          child: MovieScreen(), // <-- Add a child widget here
        ),
        //iconColor: Colors.red,
      ),
    );
  }
}

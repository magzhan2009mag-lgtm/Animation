import 'package:flutter/material.dart';

import 'pages/controller_page.dart';
import 'pages/curves_page.dart';
import 'pages/simultaneous_page.dart';
import 'pages/staggered_page.dart';
import 'pages/status_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Анимация',
      theme: ThemeData(colorSchemeSeed: Colors.pink),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const _lessons = <(String, Widget)>[
    ('AnimationController и Animation', ControllerPage()),
    ('Контроль за ходом анимации', StatusPage()),
    ('Анимация на основе кривых (Curves)', CurvesPage()),
    ('Одновременная анимация', SimultaneousPage()),
    ('Поэтапная анимация', StaggeredPage()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Анимация: уроки')),
      body: ListView(
        children: [
          for (final (index, lesson) in _lessons.indexed)
            ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text(lesson.$1),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => lesson.$2),
              ),
            ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'pages/liste_courses_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ma Liste de Courses',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const ListeCoursesPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
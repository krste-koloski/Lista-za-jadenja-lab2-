import 'package:flutter/material.dart';
import 'screens/categories_screen.dart';

void main() {
  runApp(const MealDbApp());
}

class MealDbApp extends StatelessWidget {
  const MealDbApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TheMealDB - Lab2',
      theme: ThemeData(primarySwatch: Colors.deepOrange),
      home: const CategoriesScreen(),
    );
  }
}

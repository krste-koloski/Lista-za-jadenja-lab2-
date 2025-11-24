import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;

  const CategoryCard({super.key, required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical:8, horizontal:16),
      child: ListTile(
        onTap: onTap,
        leading: SizedBox(
          width: 64,
          child: Image.network(category.thumbnail, fit: BoxFit.cover),
        ),
        title: Text(category.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
          category.description.length > 80 ? category.description.substring(0,80)+'...' : category.description,
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/meal_detail.dart';

class MealDetailScreen extends StatelessWidget {
  final MealDetail mealDetail;

  const MealDetailScreen({super.key, required this.mealDetail});

  Future<void> _openYoutube(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null && await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(mealDetail.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (mealDetail.thumbnail.isNotEmpty)
              Image.network(mealDetail.thumbnail, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(mealDetail.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('Категорија: \${mealDetail.category} • Област: \${mealDetail.area}'),
                const SizedBox(height: 12),
                Text('Инструкции:', style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(mealDetail.instructions),
                const SizedBox(height: 12),
                Text('Состојки:', style: const TextStyle(fontWeight: FontWeight.bold)),
                ...mealDetail.ingredients.entries.map((e) => Text('- \${e.key}: \${e.value}')),
                const SizedBox(height: 12),
                if (mealDetail.youtube.isNotEmpty)
                  ElevatedButton.icon(
                    onPressed: () => _openYoutube(mealDetail.youtube),
                    icon: const Icon(Icons.play_circle_fill),
                    label: const Text('Отвори YouTube'),
                  ),
              ]),
            )
          ],
        ),
      ),
    );
  }
}

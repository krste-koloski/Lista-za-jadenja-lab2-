import 'package:flutter/material.dart';
import '../models/category.dart';
import '../services/api_service.dart';
import '../widgets/category_card.dart';
import 'meals_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final ApiService api = ApiService();
  List<Category> _categories = [];
  List<Category> _filtered = [];
  bool _loading = true;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() { _loading = true; });
    try {
      final cats = await api.fetchCategories();
      setState(() {
        _categories = cats;
        _filtered = cats;
      });
    } catch (e) {
      // ignore
    } finally {
      setState(() { _loading = false; });
    }
  }

  void _search(String q) {
    setState(() {
      _query = q;
      _filtered = _categories.where((c) => c.name.toLowerCase().contains(q.toLowerCase())).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Категории јадења'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _load,
            tooltip: 'Обнови',
          ),
          IconButton(
            icon: const Icon(Icons.shuffle),
            onPressed: () async {
              final random = await api.fetchRandomMeal();
              if (!mounted) return;
              Navigator.push(context, MaterialPageRoute(builder: (_) => MealsScreen(mealDetail: random, fromRandom: true)));
            },
            tooltip: 'Рандом рецепт',
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: _search,
              decoration: InputDecoration(
                hintText: 'Пребарај категории...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                fillColor: Colors.white,
                filled: true,
              ),
            ),
          ),
        ),
      ),
      body: _loading ? const Center(child: CircularProgressIndicator()) : RefreshIndicator(
        onRefresh: _load,
        child: ListView.builder(
          itemCount: _filtered.length,
          itemBuilder: (context, index) {
            final cat = _filtered[index];
            return CategoryCard(
              category: cat,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => MealsScreen(category: cat.name)));
              },
            );
          },
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/api_service.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';
import '../models/meal_detail.dart';

class MealsScreen extends StatefulWidget {
  final String? category;
  final MealDetail? mealDetail;
  final bool fromRandom;

  const MealsScreen({super.key, this.category, this.mealDetail, this.fromRandom = false});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final ApiService api = ApiService();
  List<Meal> _meals = [];
  List<Meal> _filtered = [];
  bool _loading = true;
  String _query = '';

  @override
  void initState() {
    super.initState();
    if (widget.fromRandom && widget.mealDetail != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.push(context, MaterialPageRoute(builder: (_) => MealDetailScreen(mealDetail: widget.mealDetail!)));
      });
    } else {
      _load();
    }
  }

  Future<void> _load() async {
    setState(() { _loading = true; });
    try {
      if (widget.category != null) {
        final meals = await api.fetchMealsByCategory(widget.category!);
        setState(() {
          _meals = meals;
          _filtered = meals;
        });
      } else {
        setState(() {
          _meals = [];
          _filtered = [];
        });
      }
    } catch (e) {
      // ignore
    } finally {
      setState(() { _loading = false; });
    }
  }

  void _search(String q) async {
    setState(() { _query = q; _loading = true; });
    try {
      if (q.trim().isEmpty) {
        setState(() { _filtered = _meals; });
      } else {
        final results = await api.searchMeals(q);
        setState(() { _filtered = results; });
      }
    } catch (e) {
      // ignore
    } finally {
      setState(() { _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.category ?? 'Јадења';
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: _search,
              decoration: InputDecoration(
                hintText: 'Пребарај јадења...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                fillColor: Colors.white,
                filled: true,
              ),
            ),
          ),
        ),
      ),
      body: _loading ? const Center(child: CircularProgressIndicator()) : Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: _filtered.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.8, crossAxisSpacing: 8, mainAxisSpacing: 8),
          itemBuilder: (context, index) {
            final meal = _filtered[index];
            return MealCard(
              meal: meal,
              onTap: () async {
                final detail = await api.fetchMealDetail(meal.id);
                if (!mounted) return;
                Navigator.push(context, MaterialPageRoute(builder: (_) => MealDetailScreen(mealDetail: detail)));
              },
            );
          },
        ),
      ),
    );
  }
}

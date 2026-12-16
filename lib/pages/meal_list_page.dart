import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../widgets/error_view.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_page.dart';

/// Halaman UAS: daftar resep yang dapat dipakai ulang.
/// Dipakai oleh halaman kategori maupun halaman negara asal masakan.
/// [loader] adalah fungsi async yang mengambil data dari API.
class MealListPage extends StatefulWidget {
  final String title;
  final Future<List<Meal>> Function() loader;

  const MealListPage({super.key, required this.title, required this.loader});

  @override
  State<MealListPage> createState() => _MealListPageState();
}

class _MealListPageState extends State<MealListPage> {
  late Future<List<Meal>> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.loader();
  }

  void _reload() {
    setState(() {
      _future = widget.loader();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: FutureBuilder<List<Meal>>(
        future: _future,
        builder: (context, snapshot) {
          // LOADING
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // ERROR
          if (snapshot.hasError) {
            return ErrorView(
              message: snapshot.error.toString(),
              onRetry: _reload,
            );
          }
          // SUCCESS
          final meals = snapshot.data ?? [];
          if (meals.isEmpty) {
            return const Center(child: Text('Belum ada resep.'));
          }
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
            itemCount: meals.length,
            itemBuilder: (context, index) {
              final meal = meals[index];
              return MealCard(
                meal: meal,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MealDetailPage(mealId: meal.id),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

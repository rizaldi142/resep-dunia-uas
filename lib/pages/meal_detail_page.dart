import 'package:flutter/material.dart';

import '../models/meal_detail.dart';
import '../services/meal_service.dart';
import '../widgets/error_view.dart';

/// Halaman baru UAS: detail resep (bahan dan langkah memasak).
class MealDetailPage extends StatefulWidget {
  final String mealId;

  const MealDetailPage({super.key, required this.mealId});

  @override
  State<MealDetailPage> createState() => _MealDetailPageState();
}

class _MealDetailPageState extends State<MealDetailPage> {
  final MealService _service = MealService();
  late Future<MealDetail> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.getMealDetail(widget.mealId);
  }

  void _reload() {
    setState(() {
      _future = _service.getMealDetail(widget.mealId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Resep'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: FutureBuilder<MealDetail>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return ErrorView(
              message: snapshot.error?.toString() ?? 'Data kosong.',
              onRetry: _reload,
            );
          }
          final meal = snapshot.data!;
          return ListView(
            children: [
              Image.network(
                meal.thumbnail,
                height: 240,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) => const SizedBox(
                  height: 240,
                  child: Center(child: Icon(Icons.broken_image, size: 48)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      meal.name,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        Chip(label: Text(meal.category)),
                        Chip(label: Text(meal.area)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Bahan-bahan',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    for (final item in meal.ingredients)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Text('• $item'),
                      ),
                    const SizedBox(height: 16),
                    Text(
                      'Cara membuat',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(meal.instructions),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

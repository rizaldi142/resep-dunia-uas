import 'package:flutter/material.dart';

import '../models/meal_category.dart';
import '../services/meal_service.dart';
import '../widgets/error_view.dart';
import 'meal_list_page.dart';

/// Halaman baru UAS: daftar kategori resep.
class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  final MealService _service = MealService();
  late Future<List<MealCategory>> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.getCategories();
  }

  void _reload() {
    setState(() {
      _future = _service.getCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kategori Resep'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: FutureBuilder<List<MealCategory>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return ErrorView(
              message: snapshot.error.toString(),
              onRetry: _reload,
            );
          }
          final categories = snapshot.data ?? [];
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final c = categories[index];
              return Card(
                child: ListTile(
                  leading: Image.network(
                    c.thumbnail,
                    width: 64,
                    errorBuilder: (context, error, stack) =>
                        const Icon(Icons.restaurant),
                  ),
                  title: Text(
                    c.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    c.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MealListPage(
                          title: c.name,
                          loader: () => _service.getMealsByCategory(c.name),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

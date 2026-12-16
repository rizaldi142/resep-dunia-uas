import 'package:flutter/material.dart';

import '../services/meal_service.dart';
import '../widgets/error_view.dart';
import 'meal_list_page.dart';

/// Halaman baru UAS: daftar negara/daerah asal masakan.
class AreaPage extends StatefulWidget {
  const AreaPage({super.key});

  @override
  State<AreaPage> createState() => _AreaPageState();
}

class _AreaPageState extends State<AreaPage> {
  final MealService _service = MealService();
  late Future<List<String>> _future;

  /// Emoji bendera untuk mempercantik tampilan.
  static const Map<String, String> _flags = {
    'American': '🇺🇸',
    'British': '🇬🇧',
    'Canadian': '🇨🇦',
    'Chinese': '🇨🇳',
    'Croatian': '🇭🇷',
    'Dutch': '🇳🇱',
    'Egyptian': '🇪🇬',
    'Filipino': '🇵🇭',
    'French': '🇫🇷',
    'Greek': '🇬🇷',
    'Indian': '🇮🇳',
    'Irish': '🇮🇪',
    'Italian': '🇮🇹',
    'Jamaican': '🇯🇲',
    'Japanese': '🇯🇵',
    'Kenyan': '🇰🇪',
    'Malaysian': '🇲🇾',
    'Mexican': '🇲🇽',
    'Moroccan': '🇲🇦',
    'Norwegian': '🇳🇴',
    'Polish': '🇵🇱',
    'Portuguese': '🇵🇹',
    'Russian': '🇷🇺',
    'Spanish': '🇪🇸',
    'Thai': '🇹🇭',
    'Tunisian': '🇹🇳',
    'Turkish': '🇹🇷',
    'Ukrainian': '🇺🇦',
    'Uruguayan': '🇺🇾',
    'Vietnamese': '🇻🇳',
  };

  @override
  void initState() {
    super.initState();
    _future = _service.getAreas();
  }

  void _reload() {
    setState(() {
      _future = _service.getAreas();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Masakan per Negara'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: FutureBuilder<List<String>>(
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
          final areas = snapshot.data ?? [];
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 2.2,
            ),
            itemCount: areas.length,
            itemBuilder: (context, index) {
              final area = areas[index];
              return Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MealListPage(
                        title: 'Masakan $area',
                        loader: () => _service.getMealsByArea(area),
                      ),
                    ),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _flags[area] ?? '🍽️',
                          style: const TextStyle(fontSize: 24),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          area,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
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

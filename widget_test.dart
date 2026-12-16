import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:resep_dunia/models/meal.dart';
import 'package:resep_dunia/models/meal_detail.dart';
import 'package:resep_dunia/widgets/error_view.dart';
import 'package:resep_dunia/widgets/meal_card.dart';

void main() {
  test('MealDetail.fromJson menggabungkan takaran dan bahan', () {
    final detail = MealDetail.fromJson({
      'idMeal': '1',
      'strMeal': 'Nasi Goreng',
      'strCategory': 'Rice',
      'strArea': 'Indonesian',
      'strInstructions': 'Goreng.',
      'strMealThumb': 'http://example.com/a.jpg',
      'strYoutube': '',
      'strIngredient1': 'Rice',
      'strMeasure1': '2 cups',
      'strIngredient2': 'Egg',
      'strMeasure2': '',
      'strIngredient3': '',
      'strMeasure3': '',
    });
    expect(detail.ingredients, ['2 cups Rice', 'Egg']);
    expect(detail.youtube, isNull);
  });

  testWidgets('ErrorView menampilkan pesan dan tombol coba lagi',
      (tester) async {
    var retried = false;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ErrorView(message: 'Gagal', onRetry: () => retried = true),
      ),
    ));
    expect(find.text('Gagal'), findsOneWidget);
    await tester.tap(find.text('Coba lagi'));
    expect(retried, isTrue);
  });

  testWidgets('MealCard menampilkan nama resep', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: 200,
          height: 250,
          child: MealCard(
            meal: Meal(id: '1', name: 'Soto', thumbnail: ''),
          ),
        ),
      ),
    ));
    expect(find.text('Soto'), findsOneWidget);
  });
}

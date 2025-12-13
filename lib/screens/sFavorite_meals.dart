import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lab2/main.dart';
import 'package:lab2/models/meal.dart';
import 'package:lab2/widgets/meal_card.dart';

class FavoriteMealsPage extends StatelessWidget {
  const FavoriteMealsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteMeals = allFavoriteMeals
        .where((meal) => meal.favorite)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite meals'),
      ),
      body: favoriteMeals.isEmpty
          ? const Center(
        child: Text(
          'List is empty!',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      )
          : GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
          childAspectRatio: 200 / 250,
        ),
        itemCount: favoriteMeals.length,
        itemBuilder: (context, index) {
          return MealCard(
            meal: favoriteMeals[index],
          );
        },
      ),
    );
  }
}

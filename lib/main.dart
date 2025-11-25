import 'package:flutter/material.dart';
import 'package:lab2/models/meal.dart';
import 'package:lab2/screens/sCategories.dart';
import 'package:lab2/screens/sMeal_Details.dart';
import 'package:lab2/screens/sMeals.dart';
import 'package:lab2/models/category.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meals App',
      initialRoute: '/',
      onGenerateRoute: (settings) {
        if (settings.name == '/') {
          return MaterialPageRoute(
            builder: (context) => const CategoriesScreen(title: 'Categories'),
          );
        } else if (settings.name == '/meals') {
          final category = settings.arguments as Category;
          return MaterialPageRoute(
            builder: (context) => MealsByCategoryScreen(
              categoryName: category.name,
            ),
          );
        }else if (settings.name == '/mealDetails') {
          final meal = settings.arguments as Meal;
          return MaterialPageRoute(
            builder: (context) => MealDetailsPage(meal: meal),
          );
        }
        return null;
      },
    );
  }
}
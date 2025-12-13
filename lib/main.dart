import 'package:flutter/material.dart';
import 'package:lab2/models/meal.dart';
import 'package:lab2/screens/sCategories.dart';
import 'package:lab2/screens/sMeal_Details.dart';
import 'package:lab2/screens/sMeals.dart';
import 'package:lab2/models/category.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:lab2/services/api.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:lab2/screens/sFavorite_meals.dart';

List<Meal> allFavoriteMeals = [];

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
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
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(
              builder: (_) => const CategoriesScreen(title: 'Categories'),
            );
          case '/meals':
            final category = settings.arguments as Category;
            return MaterialPageRoute(
              builder: (_) => MealsByCategoryScreen(
                categoryName: category.name,
              ),
            );
          case '/mealDetails':
            final meal = settings.arguments as Meal;
            return MaterialPageRoute(
              builder: (_) => MealDetailsPage(meal: meal),
            );
          case '/favorites':
            return MaterialPageRoute(
              builder: (_) => const FavoriteMealsPage(),
            );
          default:
            return null;
        }
      },
    );
  }
}

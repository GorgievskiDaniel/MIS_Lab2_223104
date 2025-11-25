import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lab2/services/api.dart';
import '../models/meal.dart';

class MealCard extends StatelessWidget{
  final Meal meal;

  const MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final detailMeal = await ApiService().fetchMealDetails(meal.id);
        Navigator.pushNamed(context, "/mealDetails", arguments: detailMeal);
      },
      child: Card(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.blueAccent, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    meal.thumbnail,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(meal.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold,),
              ),
            ],
          ),
        ),
      ),
    );
  }

}
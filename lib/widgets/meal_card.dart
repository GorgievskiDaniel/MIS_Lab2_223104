import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lab2/main.dart';
import 'package:lab2/services/api.dart';
import '../models/meal.dart';

class MealCard extends StatefulWidget {
  final Meal meal;

  const MealCard({
    super.key,
    required this.meal,
  });

  @override
  State<MealCard> createState() => _MealCardState();
}

class _MealCardState extends State<MealCard> {
  Future<void> _openMealDetails() async {
    final mealDetails =
    await ApiService().fetchMealDetails(widget.meal.id);

    if (!mounted) return;

    Navigator.pushNamed(
      context,
      '/mealDetails',
      arguments: mealDetails,
    );
  }

  void _toggleFavorite() {
    setState(() {
      widget.meal.favorite = !widget.meal.favorite;

      if (widget.meal.favorite) {
        if (!allFavoriteMeals.any((m) => m.id == widget.meal.id)) {
          allFavoriteMeals.add(widget.meal);
        }
      } else {
        allFavoriteMeals.removeWhere(
              (m) => m.id == widget.meal.id,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isFavorite = widget.meal.favorite;

    return GestureDetector(
      onTap: _openMealDetails,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: Colors.red.shade300,
            width: 2,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    widget.meal.thumbnail,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.meal.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  onPressed: _toggleFavorite,
                  icon: Icon(
                    isFavorite
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: isFavorite
                        ? Colors.red
                        : Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}




// class MealCard extends StatelessWidget{
//   final Meal meal;
//
//   const MealCard({super.key, required this.meal});
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () async {
//         final detailMeal = await ApiService().fetchMealDetails(meal.id);
//         Navigator.pushNamed(context, "/mealDetails", arguments: detailMeal);
//       },
//       child: Card(
//         shape: RoundedRectangleBorder(
//           side: BorderSide(color: Colors.blueAccent, width: 2),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         elevation: 4,
//         child: Padding(
//           padding: const EdgeInsets.all(10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Expanded(
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(8),
//                   child: Image.network(
//                     meal.thumbnail,
//                     width: double.infinity,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Text(meal.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold,),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
// }
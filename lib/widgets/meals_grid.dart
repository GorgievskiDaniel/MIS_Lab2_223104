import 'package:flutter/cupertino.dart';
import 'package:lab2/models/meal.dart';

import 'meal_card.dart';

class MealsGrid extends StatefulWidget{
  final List<Meal> meals;

  const MealsGrid({super.key, required this.meals});

  @override
  State<StatefulWidget> createState()=>_MealsGridState();


}

class _MealsGridState extends State<MealsGrid> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
      mainAxisSpacing: 4,
      crossAxisSpacing: 4,
      childAspectRatio: 200/244,
    ),
        itemCount: widget.meals.length,
        itemBuilder: (context,index){
          return MealCard(meal:widget.meals[index]);
        });
  }

}
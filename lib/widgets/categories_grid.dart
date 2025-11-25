import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lab2/models/category.dart';
import 'package:lab2/widgets/category_card.dart';

class CategoriesGrid extends StatefulWidget{
  final List<Category> categories;
  const CategoriesGrid({super.key, required this.categories});


  @override
  State<StatefulWidget> createState()=>_CategoriesGridState();

}

class _CategoriesGridState extends State<CategoriesGrid>{

  @override
  Widget build(BuildContext context) {
    return GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
      mainAxisSpacing: 4,crossAxisSpacing: 4,childAspectRatio: 200/244,
    ),
        itemCount: widget.categories.length,
        itemBuilder: (context,index){
          return CategoryCard(category:widget.categories[index]);
        });
  }

}
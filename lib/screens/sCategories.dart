import 'package:flutter/material.dart';
import 'package:lab2/models/category.dart';
import 'package:lab2/services/api.dart';
import 'package:lab2/widgets/categories_grid.dart';

import '../models/meal.dart';

class CategoriesScreen extends StatefulWidget{
  final String title;

  const CategoriesScreen({super.key, required this.title});

  @override
  State<StatefulWidget> createState()=>_CategoriesScreenState();

}

class _CategoriesScreenState extends State<CategoriesScreen>{

  late List<Category> _categories = [];
  List<Category> _filteredCategories = [];
  ApiService apiService = ApiService();
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.greenAccent,
        actions: [
          IconButton(onPressed: () async {
            final Meal random_meal = await apiService.fetchRanomMeal();
            Navigator.pushNamed(context, '/mealDetails',arguments: random_meal);
          }, icon: Icon(Icons.set_meal), tooltip: 'Random recipe',)
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search category by name...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: filterCategoriesByName,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: CategoriesGrid(categories: _filteredCategories),
            ),
          ),
        ],
      ),
    );
  }


  void loadCategories() async{
    final List<Category> categories = await apiService.fetchCategories();
    setState(() {
      _categories=categories;
      _filteredCategories=categories;
      isLoading=false;
    });
  }

  void filterCategoriesByName(String query){
    if(query.isEmpty){
      setState(() {
        _filteredCategories=_categories;
      });
    }else{
      setState(() {
        _filteredCategories = _categories.where((category)=>category.name.toLowerCase().contains(query.toLowerCase())).toList();
      });
    }
  }
}
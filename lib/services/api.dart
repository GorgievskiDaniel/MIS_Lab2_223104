import 'package:lab2/models/category.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lab2/models/meal.dart';

class ApiService{
  Future<List<Category>> fetchCategories() async{
    List<Category> categoriesList = [];
    final url = Uri.parse("https://www.themealdb.com/api/json/v1/1/categories.php");
    final api_response = await http.get(url);
    if(api_response.statusCode == 200){
      final data = jsonDecode(api_response.body);
      final List list = data['categories'];
      for(var item in list){
        categoriesList.add(Category.fromJson(item));
      }
      return categoriesList;
    }else{
      throw Exception("Failed to load categories");
    }
  }
  //za fetch na meals po kategorija
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final url = Uri.parse(
        "https://www.themealdb.com/api/json/v1/1/filter.php?c=$category");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List list = data['meals'];
      List<Meal> meals = [];
      for (var item in list) {
        meals.add(Meal.fromJson(item));
      }
      return meals;
    } else {
      throw Exception("Failed to load meals by category");
    }
  }
  Future<Meal> fetchMealDetails(String id) async {
    final url = Uri.parse(
        "https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id");
    final api_response = await http.get(url);
    if (api_response.statusCode == 200) {
      final data = jsonDecode(api_response.body);
      final mealData = data['meals'][0];
      return Meal.fromDetailJson(mealData);
    } else {
      throw Exception("Failed to load meal details");
    }
  }
  Future<Meal> fetchRanomMeal() async {
    final url = Uri.parse('https://www.themealdb.com/api/json/v1/1/random.php');
    final api_response = await http.get(url);
    if(api_response.statusCode == 200){
      final data = jsonDecode(api_response.body);
      final random_meal = data['meals'][0];
      return Meal.fromDetailJson(random_meal);
    }else{
      throw Exception('No random meal.');
    }
  }

}
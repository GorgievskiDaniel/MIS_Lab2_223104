class Meal {
  final String id;
  final String name;
  final String thumbnail;
  final String? instructions;
  final List<String>? ingredients;
  final String? youtubeLink;
  bool favorite;

  Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.instructions,
    this.ingredients,
    this.youtubeLink,
    this.favorite= false,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'],
      name: json['strMeal'],
      thumbnail: json['strMealThumb'],
      instructions: null,
      ingredients: null,
      youtubeLink: null,
    );
  }

  factory Meal.fromDetailJson(Map<String, dynamic> json) {
    List<String> ingredientsList = [];
    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];
      if (ingredient != null && ingredient.isNotEmpty && ingredient.trim() != '') {
        ingredientsList.add("$ingredient - $measure");
      }
    }

    return Meal(
      id: json['idMeal'],
      name: json['strMeal'],
      thumbnail: json['strMealThumb'],
      instructions: json['strInstructions'],
      ingredients: ingredientsList,
      youtubeLink: json['strYoutube'],
    );
  }
}
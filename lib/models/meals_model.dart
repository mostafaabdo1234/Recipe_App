class MealsModel {
  final String id;
  final String mealImage;
  final String mealName;
  final String category;
  final String? instructions;
  final String? youtube;
  final List<Map<String, String>>? ingredients;

  MealsModel({
    required this.id,
    required this.mealImage,
    required this.mealName,
    required this.category,
    this.instructions,
    this.youtube,
    this.ingredients,
  });
  factory MealsModel.fromJson(json) {
    List<Map<String, String>> ingredientsList = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final amount = json['strMeasure$i'];
      if (ingredient != null &&
          ingredient.toString().isNotEmpty &&
          amount != null &&
          amount.toString().isNotEmpty) {
        ingredientsList.add({'amount': amount, 'ingredient': ingredient});
      }
    }
    return MealsModel(
      id: json['idMeal']?.toString() ?? '',
      mealImage: json['strMealThumb'] ?? '',
      mealName: json['strMeal'] ?? '',
      category: json['strCategory'] ?? '',
      instructions: json['strInstructions'] ?? '',
      youtube: json['strYoutube'] ?? '',
      ingredients: ingredientsList,
    );
  }
}

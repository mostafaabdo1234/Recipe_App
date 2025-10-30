class MealsCategoryModel {
  final String id;
  final String image;
  final String name;

  MealsCategoryModel({required this.id,required this.image, required this.name});
  factory MealsCategoryModel.fromJson(json) {
    return MealsCategoryModel(
      id: json['idMeal']?.toString()??'',
      image: json['strMealThumb'],
      name: json['strMeal'],
    );
  }
}

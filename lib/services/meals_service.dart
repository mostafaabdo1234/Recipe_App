import 'package:dio/dio.dart';
import 'package:recipe_app/models/category_model.dart';
import 'package:recipe_app/models/meals_category_model.dart';
import 'package:recipe_app/models/meals_model.dart';

class MealsService {
  final dio = Dio();
  Future<List<MealsModel>> searchMeals({required String mealsName}) async {
    try {
      var response = await dio.get(
        'https://www.themealdb.com/api/json/v1/1/search.php?s=$mealsName',
      );
      Map<String, dynamic> jsonData = response.data;
      if (jsonData['meals'] == null) {
        return [];
      }
      List<dynamic> meals = jsonData['meals'];
      List<MealsModel> mealsList = [];
      for (var meal in meals) {
        MealsModel mealsModel = MealsModel.fromJson(meal);
        mealsList.add(mealsModel);
      }
      return mealsList;
    } on DioException catch (e) {
      return [];
    }
  }

  Future<MealsModel?> detailsMeals({required String id}) async {
    try {
      var response = await dio.get(
        'https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id',
      );
      Map<String, dynamic> jsonData = response.data;
      if (jsonData['meals'] == null) {
        return null;
      }
      return MealsModel.fromJson(jsonData['meals'][0]);
    } on DioException catch (e) {
      return null;
    }
  }

  Future<List<CategoryModel>> categoriesMeals() async {
    try {
      var response = await dio.get(
        'https://www.themealdb.com/api/json/v1/1/categories.php',
      );
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> allCategories = jsonData['categories'];
      if (allCategories == null) {
        return [];
      }
      List<CategoryModel> categoryList = [];
      for (var category in allCategories) {
        CategoryModel categoryModel = CategoryModel.fromJson(category);
        categoryList.add(categoryModel);
      }
      return categoryList;
    } on Exception catch (e) {
      return [];
    }
  }

  Future<List<MealsCategoryModel>> allMealsInCategory({
    required String category,
  }) async {
    try {
      var response = await dio.get(
        'https://www.themealdb.com/api/json/v1/1/filter.php?c=$category',
      );
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> allMeals = jsonData['meals'];
      if (allMeals == null) {
        return [];
      }
      List<MealsCategoryModel> mealsList = [];
      for (var meal in allMeals) {
        MealsCategoryModel mealsCategoryModel = MealsCategoryModel.fromJson(
          meal,
        );
        mealsList.add(mealsCategoryModel);
      }
      return mealsList;
    } on Exception catch (e) {
      return [];
    }
  }
}

import 'package:flutter/material.dart';
import 'package:recipe_app/models/meals_category_model.dart';
import 'package:recipe_app/widgets/custom_meals_card.dart';

class CustomMealsGridview extends StatelessWidget {
  const CustomMealsGridview({super.key, required this.mealsList});
  final List<MealsCategoryModel> mealsList;
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.55
      ),
      itemCount: mealsList.length,
      physics: BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return CustomMealsCard(mealsCategoryModel: mealsList[index],);
      },
    );
  }
}

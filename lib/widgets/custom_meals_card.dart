import 'package:flutter/material.dart';
import 'package:recipe_app/models/meals_category_model.dart';
import 'package:recipe_app/pages/details_page.dart';

class CustomMealsCard extends StatelessWidget {
  const CustomMealsCard({super.key, required this.mealsCategoryModel});
  final MealsCategoryModel mealsCategoryModel;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(context, DetailsPage.id1,arguments: mealsCategoryModel.id);
        },
        child: Card(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(16),
          ),
          elevation: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.vertical(
                  top: Radius.circular(16),
                ),
                child: Image.network(
                  mealsCategoryModel.image,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 12,
                ),
                child: Text(
                  mealsCategoryModel.name,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 3,
                  style: TextStyle(fontSize: 21),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

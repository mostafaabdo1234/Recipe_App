import 'package:flutter/material.dart';
import 'package:recipe_app/models/meals_model.dart';
import 'package:recipe_app/widgets/custom_card.dart';

class CustomGridview extends StatelessWidget {
  const CustomGridview({super.key, required this.mealss});
  final List<MealsModel> mealss;
  @override
  Widget build(BuildContext context) {
    return mealss.isEmpty
        ? Center(
            child: Text(
              'No meals found',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23),
            ),
          )
        : GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.52,
            ),
            itemCount: mealss.length,
            physics: BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              return CustomCard(mealsModel: mealss[index]);
            },
          );
  }
}

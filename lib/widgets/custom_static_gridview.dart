import 'package:flutter/material.dart';
import 'package:recipe_app/models/meals_model.dart';
import 'package:recipe_app/widgets/custom_ststic_card.dart';

class CustomStaticGridview extends StatelessWidget {
  const CustomStaticGridview({super.key});
  @override
  Widget build(BuildContext context) {
    final List<MealsModel> mealss = [
      MealsModel(
        id: '52795',
        mealImage:
            'https://www.themealdb.com/images/media/meals/wyxwsp1486979827.jpg',
        mealName: 'Chicken Handi',
        category: 'Chicken',
      ),
      MealsModel(
        id: '52806',
        mealImage:
            'https://www.themealdb.com/images/media/meals/qptpvt1487339892.jpg',
        mealName: 'Tandoori chicken',
        category: 'Chicken',
      ),
      MealsModel(
        id: '53033',
        mealImage:
            'https://www.themealdb.com/images/media/meals/kw92t41604181871.jpg',
        mealName: 'Japanese gohan rice',
        category: 'Side',
      ),
      MealsModel(
        id: '52795',
        mealImage:
            'https://www.themealdb.com/images/media/meals/wyxwsp1486979827.jpg',
        mealName: 'Chicken Handi',
        category: 'Chicken',
      ),
      MealsModel(
        id: '52944',
        mealImage:
            'https://www.themealdb.com/images/media/meals/1520084413.jpg',
        mealName: 'Escovitch Fish',
        category: 'Seafood',
      ),
      MealsModel(
        id: '53045',
        mealImage:
            'https://www.themealdb.com/images/media/meals/do7zps1614349775.jpg',
        mealName: 'Portuguese fish stew (Caldeirada de peixe)',
        category: 'Seafood',
      ),
    ];
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.5,
      ),
      itemCount: mealss.length,
      physics: BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return CustomStsticCard(mealsModel: mealss[index]);
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:recipe_app/models/meals_model.dart';
import 'package:recipe_app/pages/youtube_player_page.dart';
import 'package:recipe_app/widgets/custom_buttom.dart';
import 'package:recipe_app/widgets/custom_listview_builder.dart';

class CustomDetailsListview extends StatelessWidget {
  const CustomDetailsListview({super.key, required this.mealsModel});
  final MealsModel mealsModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView(
          physics: BouncingScrollPhysics(),
          children: [
            SizedBox(height: 30),
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(16),
              child: Image.network(
                mealsModel.mealImage,
                height: 240,
                fit: BoxFit.fill,
              ),
            ),
            SizedBox(height: 20),
            Text(
              mealsModel.mealName,
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),
            Text(mealsModel.category, style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            Text(
              'Ingredients',
              style: TextStyle(fontSize: 29, fontWeight: FontWeight.bold),
            ),
            CustomListviewBuilder(ingredients: mealsModel.ingredients ?? []),
            Text(
              'Instructions',
              style: TextStyle(fontSize: 29, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              mealsModel.instructions ?? '',
              style: const TextStyle(fontSize: 21),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CustomButtom(
          text: 'Watch Video',
          onTap: () {
            if (mealsModel.youtube != null && mealsModel.youtube!.isNotEmpty) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => VideoPage(youtubeUrl: mealsModel.youtube!),
                ),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('No video available for this meal'),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:recipe_app/models/category_model.dart';
import 'package:recipe_app/widgets/custom_card_category.dart';

class CustomCategoryListview extends StatelessWidget {
  const CustomCategoryListview({super.key, required this.categoryList});
  final List<CategoryModel> categoryList;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: categoryList.length,
      physics: BouncingScrollPhysics(),
      itemBuilder: (context,index){
      return CustomCardCategory(categoryModel: categoryList[index],);
    });
  }
}
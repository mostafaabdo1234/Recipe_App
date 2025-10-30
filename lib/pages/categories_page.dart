import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/cubits/category_cubit/category_cubit.dart';
import 'package:recipe_app/cubits/category_cubit/category_state.dart';
import 'package:recipe_app/pages/main_page.dart';
import 'package:recipe_app/widgets/custom_category_listview.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<CategoryCubit>(context).getAllCategories();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            //Navigator.pushNamed(context, MainPage.id);
            Navigator.pushReplacementNamed(context, MainPage.id);
          },
          icon: Icon(Icons.arrow_back, size: 27),
        ),
        title: Text('Categories', style: TextStyle(fontSize: 26)),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
        child: BlocBuilder<CategoryCubit, CategoryState>(
          builder: (context, state) {
            if (state is LoadingState) {
              return Center(child: CircularProgressIndicator());
            } else if (state is SuccessState) {
              return Column(
                children: [
                  Expanded(
                    child: CustomCategoryListview(
                      categoryList: state.categoryModel,
                    ),
                  ),
                ],
              );
            } else if (state is FailureState) {
              return Text('there was an error, try later');
            } else {
              return Text('No categories found');
            }
          },
        ),
      ),
    );
  }
}

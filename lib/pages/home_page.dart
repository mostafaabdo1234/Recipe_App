import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/cubits/search_cubit/search_cubit.dart';
import 'package:recipe_app/cubits/search_cubit/search_state.dart';
import 'package:recipe_app/pages/initial_page.dart';
import 'package:recipe_app/widgets/custom_gridview.dart';
import 'package:recipe_app/widgets/custom_static_gridview.dart';
import 'package:recipe_app/widgets/custom_textfield.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFEFCF6),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, InitialPage.id3);
          },
          icon: Icon(Icons.arrow_back, size: 27),
        ),
        backgroundColor: const Color.fromARGB(0, 83, 67, 67),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.tune, size: 30)),
        ],
        title: Text(
          'Tasty Recipes',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            SizedBox(height: 15),
            CustomTextfield(),
            BlocBuilder<SearchCubit, SearchState>(
              builder: (context, state) {
                if (state is LoadingState) {
                  return Expanded(child: Center(child: CircularProgressIndicator(color: Colors.black,)));
                } else if (state is SuccesState) {
                  return Expanded(child: CustomGridview(mealss: state.mealls,));
                } else if (state is FailureState) {
                  return Center(child: Text('there was an error, try later'));
                } else {
                  return Expanded(child: CustomStaticGridview());
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

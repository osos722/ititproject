import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../manager/CategoryCubit.dart';
import '../../manager/categoryState.dart';
import '../../manager/servicesLocator.dart';
import '../widgets/foodContainer.dart';

class Categoryproductsscreen extends StatelessWidget {
  const Categoryproductsscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryName = ModalRoute
        .of(context)!
        .settings
        .arguments as String;
    return BlocProvider(
      create: (context) =>gitit<CategoryCubit>()..CategoryLogic(categoryName: '$categoryName'),
      child: Scaffold(
        body: BlocBuilder<CategoryCubit, CategoryStates>(
          builder: (context, state) {
            if (state is CategoryloadingState) {
              return const Center(child: CircularProgressIndicator(),);
            }
            else if (state is CategorySuccesstate) {
              return ListView.builder(
                  itemCount: state.foods.length,
                  itemBuilder: (context, index) {
                    var singleFood = state.foods[index];
                   return SingleCategoryItemWidget(
                      image: '${singleFood.imageUrl}',
                      foodName: '${singleFood.name}',
                      description: "${singleFood.description}",
                     price: singleFood.price,
                   );
                  }
              );
            }
            else {
              return const Center(child: Text('fail'));
            }
          },
        ),
      ),
    );
  }
}

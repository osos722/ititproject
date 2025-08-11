import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/detailsStates.dart';
import '../../../cubit/popularCubit.dart';
import '../../../data/apiServices.dart';
import '../widgets/AppBar.dart';

class FoodDetailScreen extends StatelessWidget {
   FoodDetailScreen({super.key,
    required this.foodname3
  });
  String foodname3;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DetailsCubit(ApiServices2())..fetchDetails(foodname3), // NO API call here
      child: BlocBuilder<DetailsCubit, DetailsState>(
        builder: (context, state) {
          if (state is DetailsError) {
            return const Center(child: Text('Failed to load food details'));
          } else if (state is DetailsSuccess) {
            final food = state.food;
            return Scaffold(
              body: Padding(
                padding: const EdgeInsets.only(top: 5),
                child: ListView(
                  children: [
                    AppBarWidget(),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child:Image.network('${food.imageUrl}',
                        height: 300,
                        width: double.infinity,
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      color: Colors.white,
                      padding: const EdgeInsets.only(top: 40,right: 10,left: 10),
                      child:Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                               Text('\$${food.price}',
                                style:const TextStyle(
                                  color: Colors.red,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            ],
                          ),
                           Row(
                            children: [
                             const SizedBox(width: 10,),
                              Text(
                                '${food.name}',
                                style:const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 28
                                ),
                              ),
                            ],
                          ),
                           Text(
                            '${food.description}',
                            style:const TextStyle(
                              fontSize: 16,),
                            textAlign: TextAlign.justify,
                          ),
                          const  SizedBox(height: 10,),
                        const  Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Delievery time: ',
                                style: TextStyle(
                                    fontSize: 20,
                                    fontStyle: FontStyle.italic,
                                    fontWeight: FontWeight.bold
                                ),
                                textAlign: TextAlign.justify,
                              ),
                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    child: Icon(CupertinoIcons.clock,color: Colors.red,),
                                  ),
                                  const Text(
                                    '30 Munites',
                                    style: TextStyle(
                                        fontSize: 20,
                                        fontStyle: FontStyle.italic,
                                        fontWeight: FontWeight.bold
                                    ),
                                    textAlign: TextAlign.justify,
                                  )
                                ],
                              )
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            );
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}








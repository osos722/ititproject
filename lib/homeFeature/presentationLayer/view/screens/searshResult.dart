import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../categoryProductsFeatures/presentationLayer/view/widgets/foodContainer.dart';
import '../../../cubit/searshCubit/searchCubit.dart';
import '../../../cubit/searshCubit/searchStates.dart';
import '../../../data/apiServices.dart';

class Searshresult extends StatelessWidget {
  const Searshresult({super.key,required this.foodNameinSearchResult});
  final String foodNameinSearchResult;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context){
          final cubit = SearchCubit(ApiServices2());
         cubit.fetchResults(foodNameinSearchResult);
         return cubit;
        },
        child:BlocBuilder<SearchCubit,SearshStates>(builder: (context,state){
          if(state is SearchLoaded){
          return  Padding(

            padding: const EdgeInsets.only(top: 20,right: 5,left: 5),
            child: ListView.builder(
            itemCount: state.foodresult.length,
            itemBuilder:(context,index){
              var foodRes=state.foodresult[index];
              return SingleCategoryItemWidget(
                image: '${foodRes.imageUrl}',
                 foodName: '${foodRes.name}',
                  description: 'view more',
                   price: foodRes.price,
                
                
              );
            },
            ),
          );}
          else if(state is SearchLoading){
            return const  Center(child: CircularProgressIndicator(),);
          }
          else{
            return const Center(child: Text('error'),);
          }
        
  }
  )
      ),
    );
  }
}

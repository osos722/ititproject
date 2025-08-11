import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:ititproject/homeFeature/cubit/searshCubit/searchStates.dart';

import '../../data/apiServices.dart';
import '../../data/popularModel.dart';

class SearchCubit extends Cubit<SearshStates>{
  SearchCubit(this._apiServices2):super(SearchInitial());
  ApiServices2 _apiServices2;
  void fetchResults(String foodnameCubit)async{
    emit(SearchLoading());
    try{
      final searchResults=await _apiServices2.getSearch(foodnameCubit);
      final resultsData = searchResults.map((e) => FoodModel.fromJson(e)).toList();
      emit(SearchLoaded(foodresult: resultsData));
    }
    catch(e){
      print(e.toString());
      emit(SearchError());
    }
  }
}



import '../../data/popularModel.dart';

class SearshStates{}

class SearchInitial extends SearshStates {}

class SearchLoaded extends SearshStates{
List<FoodModel>foodresult;
  SearchLoaded({required this.foodresult});
}

class SearchError extends SearshStates{}


class SearchLoading extends SearshStates{} 
import '../data/popularModel.dart';
abstract class DetailsState {}

class DetailsInitial extends DetailsState {}

class DetailsLoading extends DetailsState {}

class DetailsSuccess extends DetailsState {
  final FoodModel food;

  DetailsSuccess(this.food);
}

class DetailsError extends DetailsState {

}

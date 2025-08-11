// details_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/apiServices.dart';
import '../data/popularModel.dart';
import 'detailsStates.dart';

class DetailsCubit extends Cubit<DetailsState> {
  final ApiServices2 api;

  DetailsCubit(this.api) : super(DetailsLoading()) {
  }

  void fetchDetails(String foodName) async {
    emit(DetailsLoading());
    try {
      final data = await api.getPopular(foodName: foodName);
      final food = FoodModel.fromJson(data);
      emit(DetailsSuccess(food));
    } catch (e) {
      emit(DetailsError());
    }
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domainCatProducts/catRepo/catRepo.dart';
import 'categoryState.dart';

class CategoryCubit extends Cubit<CategoryStates>{
  CatRepo catRepo;
  CategoryCubit({required this.catRepo}):super(CategoryInitialState());

  Future<void> CategoryLogic({required String categoryName}) async {
    emit(CategoryloadingState());
    try {
      var results = await catRepo.getCategorieProduct(categoryName: categoryName);
      print(' success/////////////////////');
      emit(CategorySuccesstate(foods: results));
    } catch (e) {
      emit(CategoryfailState());
    }
  }

}

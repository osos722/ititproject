import '../categoryEntity/categoryEntity.dart';

abstract class CatRepo{
  Future<List<CategoryEntity>>getCategorieProduct({required String categoryName});
}
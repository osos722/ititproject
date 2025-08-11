
import '../../domainCatProducts/categoryEntity/categoryEntity.dart';

abstract class CategoryStates{}
class CategoryInitialState extends CategoryStates{}

class CategoryloadingState extends CategoryStates{}

class CategorySuccesstate extends CategoryStates{
List<CategoryEntity> foods;
CategorySuccesstate({required this.foods});
}
class CategoryfailState extends CategoryStates{}


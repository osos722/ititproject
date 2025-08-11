
import '../../../core/apiServices/apiServices.dart';
import '../../domainCatProducts/categoryEntity/categoryEntity.dart';
import '../models/categoriesModel.dart';

abstract class RemoteDataSourceCat{
  Future<List<CategoryEntity>>GetCatProducts({required String urlCat });
}

class RemoteDataSorceCarImple extends RemoteDataSourceCat{
  ApiServices apiServices;
  RemoteDataSorceCarImple({required this.apiServices});
  @override
  Future<List<CategoryEntity>> GetCatProducts({required String urlCat}) async{
   var data= await apiServices.get(url: urlCat);
  return (data as List).map<CategoryEntity>((e)=>CategoryModel.fromJason(e)).toList();
  }
}


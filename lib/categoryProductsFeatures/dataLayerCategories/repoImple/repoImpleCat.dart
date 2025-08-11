
import '../../domainCatProducts/catRepo/catRepo.dart';
import '../../domainCatProducts/categoryEntity/categoryEntity.dart';
import '../categoriesDataSource/dataSourceCategory.dart';

class CateRepoImple extends CatRepo{
  RemoteDataSourceCat remoteDataSourceCat;
  CateRepoImple({required this.remoteDataSourceCat});
  @override
  Future<List<CategoryEntity>> getCategorieProduct({required String categoryName})async {
    var results= await remoteDataSourceCat.GetCatProducts(urlCat: 'https://eisaososfooddelivery.runasp.net/api/Items/category/$categoryName');
    return results ;
  }
}

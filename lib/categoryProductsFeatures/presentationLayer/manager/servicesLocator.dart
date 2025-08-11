
import 'package:get_it/get_it.dart';

import '../../../core/apiServices/apiServices.dart';
import '../../dataLayerCategories/categoriesDataSource/dataSourceCategory.dart';
import '../../dataLayerCategories/repoImple/repoImpleCat.dart';
import '../../domainCatProducts/catRepo/catRepo.dart';
import 'CategoryCubit.dart';

final gitit=GetIt.instance;
void setupServicesLocator(){
  gitit.registerLazySingleton<ApiServices>(()=>ApiServices());
  gitit.registerLazySingleton<RemoteDataSourceCat>(()=>RemoteDataSorceCarImple(apiServices: gitit()));
  gitit.registerLazySingleton<CatRepo>(()=>CateRepoImple(remoteDataSourceCat: gitit()));
  gitit.registerFactory(()=>CategoryCubit(catRepo: gitit()));
}

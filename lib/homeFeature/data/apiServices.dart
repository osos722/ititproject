import 'package:dio/dio.dart';

class ApiServices2{
  Dio dio=Dio();
  Future<dynamic>getPopular({required String foodName})async{
    var response=await dio.get('https://eisaososfooddelivery.runasp.net/api/Items/PopularNew/$foodName');
    return response.data;
  }



Future<List<Map<String,dynamic>>>getSearch(String foodName)async{
  var response=await dio.get('https://eisaososfooddelivery.runasp.net/api/Items/search/${foodName}');
 return List<Map<String, dynamic>>.from(response.data);
}

}
//Turkey-Burger
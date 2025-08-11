import 'package:dio/dio.dart';

class ApiServices{
  Dio dio=Dio();
  Future<dynamic>get({required String url})async{
    var response=await dio.get(url);
    return response.data;
  }
}


import 'package:dio/dio.dart';

import 'package:hive_flutter/adapters.dart';

import '../../core/apiServices/tokenMethod.dart';

class Profileapiservices {
  final Dio dio=Dio();
  Future<Response>getProfile()async{
    final box=await Hive.openBox('tokenBox');
    final token=await getToken('token');
    Response response=await dio.get(
      'https://eisaososfooddelivery.runasp.net/api/Profile',
      
      options: Options(
       headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token"
          },
      )
    );
    return response;
  }
}
//{"name":"osos","email":"osos","address":"man","phoneNumber":"0"}
import 'package:dio/dio.dart';

class Authapisearvices {
  final Dio dio=Dio();
  Future<Response>loginPost({required String email,required String password})async{
    Response response=await dio.post(
        'https://eisaososfooddelivery.runasp.net/api/Auth/login',
        data: {
          "username":email,
          "password":password
        },
        options: Options(
          headers: {
            "Content-Type": "application/json",
          },
        )
    );
    return response;
  }



  Future<Response>signupPost({required String email,required String password,required String email2,required phoneNumber,required String address

  })async{
    Response response=await dio.post(
        'https://eisaososfooddelivery.runasp.net/api/Auth/register',
        data: {
          "username":email,
          "password":password,
          'email':email2,
          'phoneNumber':phoneNumber,
          'address':address
        },
        options: Options(
          headers: {
            "Content-Type": "application/json",
          },
        )
    );
    return response;
  }
}
import 'package:hive/hive.dart';
Future<void>saveToken(String token)async{
  final box=await Hive.openBox('tokenBox');
  await box.put('token',token);
}

Future<String>getToken(String token)async{
  final box=await Hive.openBox('tokenBox');
  return box.get('token');
}
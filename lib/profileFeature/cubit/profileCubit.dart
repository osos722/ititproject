import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ititproject/profileFeature/cubit/profileStates.dart';

import '../dataLayer/profileApiServices.dart';
import '../dataLayer/profileModel.dart';

class ProfileCubit extends Cubit<ProfileState>{
  final Profileapiservices api;
  ProfileCubit({required this.api}):super(ProfileInitial());

  void getProfileData()async{
    emit(ProfileLoading());
    try{
    final data=await api.getProfile();
    final profilData= ProfileModel.fromJson(data.data as Map<String, dynamic>);
    emit(ProfileLoaded(profilData));
    }catch(e){
      emit(ProfileError());
    }
  }
  
}
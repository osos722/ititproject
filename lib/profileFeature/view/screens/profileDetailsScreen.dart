import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/profileCubit.dart';
import '../../cubit/profileStates.dart';
import '../../dataLayer/profileApiServices.dart';
import '../widgets/detailsContainer.dart';
import '../widgets/editButton.dart';
import '../widgets/profileImage.dart';
import 'editProfileScreen.dart';
class Profiledetailsscreen extends StatelessWidget {
  const Profiledetailsscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context)=>ProfileCubit(api:Profileapiservices())..getProfileData(),
        child: BlocBuilder<ProfileCubit,ProfileState>(
          builder: (context,state){
            if(state is ProfileLoading){
              return const Center(child: CircularProgressIndicator(),);
            }
            else if(state is ProfileLoaded){
              final profile=state.profile;
            
          
          return  SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(top: 100),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const ProfileImage(),
                   Detailscontainer(deatailType: 'Name', icona: Icons.person_sharp, containerText: profile.name,),
          
                  
                  const SizedBox(height: 30,),
                   Detailscontainer(deatailType: 'Email', icona: Icons.email, containerText: profile.email,),
          
          
                  const SizedBox(height: 30,),
                   Detailscontainer(deatailType: 'Location', icona: Icons.home, containerText: profile.address,),
          
          
                   const SizedBox(height: 30,),
                   Detailscontainer(deatailType: 'Phone', icona: Icons.call, containerText: profile.phoneNumber,),
          
          
                  const SizedBox(height: 30,),
                  Editbutton(textofButton: 'Edit Profile', buttonFunc: () {
                    Navigator.push(context,MaterialPageRoute(builder: (context){
                      return Editprofilescreen();
                    }
                    )
                    );
                  },)
                ],
              ),
            ),
          );
      
        }
        else{
          return const Center(child: Text('error'),);
        }
        
  }
  ),
      ));
  }
  }
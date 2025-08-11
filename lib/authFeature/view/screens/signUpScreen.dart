import 'package:flutter/material.dart';

import '../../../core/apiServices/tokenMethod.dart';
import '../../../homeFeature/presentationLayer/view/screens/HomeScreen.dart';
import '../../authData/authdataServices.dart';
import '../widgets/textFieldAuth.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController firstNamecontroller=TextEditingController();
  final TextEditingController adressController=TextEditingController();
  final TextEditingController phoneController=TextEditingController();
  final Authapisearvices apiService = Authapisearvices();

  bool isLoading = false;
        bool isPasswordVisible = false;
        void togglePasswordVisibility() {
    setState(() {
      isPasswordVisible = !isPasswordVisible;
    });
  }
  Future<void> handleSignUp() async {
    setState(() {
      isLoading = true;
    });

    try {
      final response = await apiService.signupPost(
        email: firstNamecontroller.text,
        password: passwordController.text,
         email2: emailController.text,
          phoneNumber: phoneController.text,
           address: adressController.text,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        print('Signup response data: ${response.data}');

        String savedToken=response.data['token'];
        await  saveToken(savedToken);
        String savedToken1=await getToken(savedToken);
        print('token from local here /////////////// ${savedToken1}');
       // Profileapiservices profileapiservices=Profileapiservices();
  //final dataprofile=await profileapiservices.getProfile();
  //print(dataprofile);
        // تم التسجيل بنجاح
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const Homescreen()),
        );
      } else {
        // فشل التسجيل
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Sign Up Failed'),
            content: Text('Status code: ${response.statusCode}\n${response.data}'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      // خطأ عام
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Error'),
          content: Text(e.toString()),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Textfieldauth (
                  label: 'Username',
                   icona: Icons.person,
                    ispassword: false,
                     toggleHidePassword: () {},
                      controller1: firstNamecontroller,                  
                  ),
                  const SizedBox(height: 30),


                     Textfieldauth (
                  label: 'Adress',
                   icona: Icons.home,
                    ispassword: false,
                     toggleHidePassword: () {},
                      controller1: adressController,                  
                  ),


                 const SizedBox(height: 30,),

                

                  Textfieldauth(controller1: phoneController,
                   label: 'phone',
                    icona: Icons.call,
                     ispassword: false,
                      toggleHidePassword: (){}
                      ),



                const SizedBox(height: 30),
                Textfieldauth(
                  controller1: emailController,
                  label: 'Email',
                  icona: Icons.email, ispassword: false, 
                  toggleHidePassword: (){},
                ),
                const SizedBox(height: 30),
                Textfieldauth(
                  controller1: passwordController,
                  label: 'Password',
                  icona: Icons.lock, ispassword: true,
                   ispasswordVisible: isPasswordVisible,
                   toggleHidePassword: togglePasswordVisibility,
                ),
                const SizedBox(height: 20),
                isLoading
                    ? const CircularProgressIndicator()
                    : TextButton(
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                        onPressed: handleSignUp,
                        child: const Text('Sign Up'),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

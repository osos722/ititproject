import 'package:flutter/material.dart';
import '../../../core/apiServices/tokenMethod.dart';
import '../../../homeFeature/presentationLayer/view/screens/HomeScreen.dart';
import '../../../navbar/bottomnavbar.dart';
import '../../authData/authdataServices.dart';
import '../widgets/loginWithOther.dart';
import '../widgets/textFieldAuth.dart';
class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final Authapisearvices apiService = Authapisearvices();

  bool isLoading = false;
      bool isPasswordVisible = false;

  void togglePasswordVisibility() {
    setState(() {
      isPasswordVisible = !isPasswordVisible;
    });
  }
  Future<void> handleLogin() async {
    setState(() {
      isLoading = true;
    });


    try {
      final response = await apiService.loginPost(
        email: emailController.text,
        password: passwordController.text,
      );

      if (response.statusCode == 200) {
        print('token ::::::::; ${response.data['token']}');
                String savedToken=response.data['token'];
        saveToken(savedToken); 
        // تسجيل الدخول ناجح، تنقل إلى الصفحة الرئيسية
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) =>  BottomNavExample()),
        );
      } else {
        // فشل تسجيل الدخول
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Login Failed'),
            content: Text('Status code: ${response.statusCode}'),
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
      // خطأ في الشبكة أو غيره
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
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 100),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
               const Align(
                  alignment: Alignment.topLeft,
                  child:  Text('  Email',
                  style: TextStyle(
                    color:Colors.black,
                    fontWeight:FontWeight.bold,
                    fontSize: 20
                  ),
                  ),
                ),
               const SizedBox(height: 7,),
                Textfieldauth(
                  controller1: emailController,
                  label: 'Username',
                  icona: Icons.email,
                   ispassword: false, toggleHidePassword: () {},
                ),
                const SizedBox(height: 30),
                 const Align(
                  alignment: Alignment.topLeft,
                  child:  Text('  Password',
                  style: TextStyle(
                    color:Colors.black,
                    fontWeight:FontWeight.bold,
                    fontSize: 20
                  ),
                  ),
                ),
               const SizedBox(height: 7,),
                Textfieldauth(
                  controller1: passwordController,
                  label: 'Password',
                  icona: Icons.lock,
                   ispassword: true,
                   ispasswordVisible: isPasswordVisible,
                    toggleHidePassword:togglePasswordVisibility,
                ),
                 Align(
                  alignment: Alignment.topRight,
                  child: InkWell(
                    onTap: (){},
                    child:const Text('Forget your password',
                    style: TextStyle(color: Colors.orange),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                isLoading
                    ? const CircularProgressIndicator()
                    : Center(
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextButton(
                                style: TextButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 12,
                                  ),
                                ),
                                onPressed: handleLogin,
                                child: const Text('Login'),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20,),
                  const  Loginwithother(textOfLogin: '  Login with Apple',icona: Icons.apple,),
                 const SizedBox(height: 30,),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

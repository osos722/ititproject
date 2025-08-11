import 'package:flutter/material.dart';

import '../../../authFeature/view/widgets/textFieldAuth.dart';
import '../widgets/editButton.dart';
import '../widgets/profileImage.dart';

class Editprofilescreen extends StatelessWidget {
  Editprofilescreen({super.key});

  // ✅ تعريف الـ TextEditingController بشكل صحيح
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController(); // ✅ الاسم الصحيح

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
                Stack(
                  children: [
                    const ProfileImage(),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: IconButton(
                        onPressed: () {
                          // هنا تضيف وظيفة لتغيير الصورة لو حبيت
                        },
                        icon: const Icon(Icons.edit),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // Name
                Textfieldauth(
                  label: 'Name',
                  icona: Icons.person,
                  ispassword: false,
                  toggleHidePassword: () {},
                  controller1: nameController,
                ),

                const SizedBox(height: 30),

                // Phone Number
                Textfieldauth(
                  label: 'Phone Number',
                  icona: Icons.phone,
                  ispassword: false,
                  toggleHidePassword: () {},
                  controller1: phoneController, // ✅ الاسم الصحيح هنا
                ),

                const SizedBox(height: 30),

                // Email
                Textfieldauth(
                  label: 'Email',
                  icona: Icons.email,
                  ispassword: false,
                  toggleHidePassword: () {},
                  controller1: emailController,
                ),

                const SizedBox(height: 30),

                // Password
                Textfieldauth(
                  label: 'Password',
                  icona: Icons.lock,
                  ispassword: true,
                  toggleHidePassword: () {},
                  controller1: passwordController,
                ),

                const SizedBox(height: 30),

                // Address
                Textfieldauth(
                  label: 'Address',
                  icona: Icons.location_on,
                  ispassword: false,
                  toggleHidePassword: () {},
                  controller1: addressController,
                ),

                const SizedBox(height: 30),

                // Submit Button
                Editbutton(
                  textofButton: 'Submit',
                  buttonFunc: () {
                    // نفذ الوظيفة اللي تبغاها هنا عند الضغط على زر الحفظ
                    print('Name: ${nameController.text}');
                    print('Phone: ${phoneController.text}');
                    print('Email: ${emailController.text}');
                    print('Password: ${passwordController.text}');
                    print('Address: ${addressController.text}');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
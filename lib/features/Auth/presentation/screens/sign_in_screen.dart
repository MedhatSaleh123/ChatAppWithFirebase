import 'package:fire_chat_app/core/widgets/custom_back.dart';
import 'package:fire_chat_app/core/widgets/custom_text.dart';
import 'package:fire_chat_app/core/widgets/custom_text_field.dart';
import 'package:fire_chat_app/features/Auth/presentation/widgets/custom_button_signin.dart';
import 'package:fire_chat_app/features/Auth/presentation/widgets/forget_password_signin.dart';
import 'package:fire_chat_app/features/Auth/presentation/widgets/or_item_signin.dart';
import 'package:fire_chat_app/features/Auth/presentation/widgets/social_media_signin.dart';
import 'package:fire_chat_app/features/Auth/presentation/widgets/welcome_header_signin.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomBack(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                SizedBox(height: 30.h),
                const WelcomeHeaderSignIn(),
                SizedBox(height: 20.h),
                const Text(
                  textAlign: TextAlign.center,
                  "Welcome back! Sign in using your social \n account or email to continue us",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20.h),

                const SocailMediaSignIn(),
                SizedBox(height: 20.h),
                const OrItemSignIn(),
                SizedBox(height: 20.h),
                const CustomText(text: "Your email"),
                CustomTextField(controller: emailController),
                SizedBox(height: 20.h),

                const CustomText(text: "Password"),
                CustomTextField(controller: passwordController),
                SizedBox(height: 150.h),

                CustomButtonSignIn(
                  formKey: formKey,
                  emailController: emailController,
                  passwordController: passwordController,
                ),
                SizedBox(height: 20.h),
                const ForgetPasswordSignIn(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

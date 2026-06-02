import 'package:fire_chat_app/core/widgets/custom_back.dart';
import 'package:fire_chat_app/core/widgets/custom_button.dart';
import 'package:fire_chat_app/core/widgets/custom_text.dart';
import 'package:fire_chat_app/core/widgets/custom_text_field.dart';
import 'package:fire_chat_app/core/widgets/validator.dart';
import 'package:fire_chat_app/features/Auth/presentation/cubit/auth_cubit.dart';
import 'package:fire_chat_app/features/Auth/presentation/cubit/auth_state.dart';
import 'package:fire_chat_app/features/Auth/presentation/widgets/rich_text_signup.dart';
import 'package:fire_chat_app/features/Auth/presentation/widgets/subtitle_signup_page.dart';
import 'package:fire_chat_app/features/home/presentation/screens/entery_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    confirmPasswordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomBack(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: BlocConsumer<SignUpCubit, SignUpState>(
            listener: (context, state) {
              if (state is SignUpFailure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }

              if (state is SignUpSuccess) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return const EnteryPage();
                    },
                  ),
                );
              }
            },
            builder: (context, state) {
              return Form(
                key: formKey,
                child: Column(
                  children: [
                    SizedBox(height: 30.h),
                    const RichTextSignUp(),
                    SizedBox(height: 15.h),
                    const SubTitleSignUpPage(),
                    SizedBox(height: 50.h),

                    const CustomText(text: "Your name"),
                    CustomTextField(
                      validator: validateName,
                      controller: nameController,
                    ),
                    SizedBox(height: 25.h),

                    const CustomText(text: "Your email"),

                    CustomTextField(
                      validator: validateEmail,

                      controller: emailController,
                    ),

                    SizedBox(height: 25.h),

                    const CustomText(text: "Password"),

                    CustomTextField(
                      validator: validatePassword,
                      controller: passwordController,
                    ),
                    SizedBox(height: 25.h),

                    const CustomText(text: "Confirm Password"),

                    CustomTextField(
                      validator: (value) {
                        if (value != passwordController.text) {
                          return 'Passwords do not match';
                        }

                        return null;
                      },
                      controller: confirmPasswordController,
                    ),
                    SizedBox(height: 130.h),

                    CustomButton(
                      backgroundColor: const Color(0xff24786D),
                      textColor: Colors.white,
                      onPressed: state is SignUpLoading
                          ? null
                          : () {
                              if (formKey.currentState!.validate()) {
                                context.read<SignUpCubit>().signUp(
                                  name: nameController.text.trim(),
                                  email: emailController.text.trim(),
                                  password: passwordController.text.trim(),
                                );
                              }
                            },
                      widget: state is SignUpLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(),
                            )
                          : const Text(
                              "Create an account",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

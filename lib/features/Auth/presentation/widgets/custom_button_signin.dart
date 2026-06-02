import 'package:fire_chat_app/core/widgets/custom_button.dart';
import 'package:fire_chat_app/features/Auth/presentation/cubit/auth_cubit.dart';
import 'package:fire_chat_app/features/Auth/presentation/cubit/auth_state.dart';
import 'package:fire_chat_app/features/home/presentation/screens/entery_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomButtonSignIn extends StatelessWidget {
  const CustomButtonSignIn({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }

        if (state is LoginSuccess) {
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
        return CustomButton(
          backgroundColor: const Color(0xff24786D),
          textColor: Colors.white,
          onPressed: state is LoginLoading
              ? null
              : () {
                  if (formKey.currentState!.validate()) {
                    context.read<LoginCubit>().login(
                      email: emailController.text.trim(),
                      password: passwordController.text,
                    );
                  }
                },
          // text: "Log in",
          widget: state is LoginLoading
              ? const CircularProgressIndicator()
              : const Text(
                  "Log in",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';

class ForgetPasswordSignIn extends StatelessWidget {
  const ForgetPasswordSignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {},
      child: const Text(
        "Forgot password?",
        style: TextStyle(color: Color(0xff24786D), fontWeight: FontWeight.bold),
      ),
    );
  }
}

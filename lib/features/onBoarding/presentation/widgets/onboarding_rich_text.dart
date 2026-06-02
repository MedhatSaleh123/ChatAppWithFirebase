import 'package:fire_chat_app/features/Auth/presentation/screens/sign_in_screen.dart';
import 'package:flutter/material.dart';

class OnboardingRichText extends StatelessWidget {
  const OnboardingRichText({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return SignInScreen();
            },
          ),
        );
      },
      child: const Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: 'Existing account? ',
              style: TextStyle(color: Colors.grey),
            ),
            TextSpan(
              text: 'Log in',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
